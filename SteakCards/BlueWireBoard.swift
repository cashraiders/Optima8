import Foundation
import Combine

struct BlueWireDispatch: Codable, Equatable, Identifiable {
    let id: String
    let title: String
    let detail: String
    let bonus: Int
    let target: Int

    fileprivate func isValid() -> Bool {
        guard id.hasPrefix("blue-hour-"), Int(id.dropFirst("blue-hour-".count)) != nil else { return false }
        return (1...3).contains(target) && (1...300).contains(bonus) &&
            (1...80).contains(title.count) && (1...220).contains(detail.count)
    }
}

private struct BlueWireMenuEntry: Decodable {
    let title: String
    let detail: String
    let bonus: Int
    let target: Int
}

private struct BlueWireSnapshot: Decodable {
    let version: Int
    let type: String
    let validForSeconds: Int
    let dispatch: BlueWireDispatch

    func isValid() -> Bool {
        version == 1 && type == "daily-dispatch" && (1...86_400).contains(validForSeconds) && dispatch.isValid()
    }
}

private struct BlueWireSavedEdition: Codable {
    let expires: Date
    let dispatch: BlueWireDispatch
}

@MainActor
final class BlueWireBoard: ObservableObject {
    @Published private(set) var online = false
    @Published private(set) var dispatch: BlueWireDispatch

    private let endpoint: URL?
    private let menu: [BlueWireMenuEntry]
    private let defaults: UserDefaults
    private let storageKey = "blue-hour.dispatch.edition.v1"
    private var edition: BlueWireSavedEdition?
    private var socket: URLSessionWebSocketTask?
    private var reader: Task<Void, Never>?
    private var pulse: Task<Void, Never>?
    private var receivedAt: Date?
    private var requestedAt = Date.distantPast
    private var openedAt = Date.distantPast
    private var retryAt = Date.distantPast
    private var retryDelay: TimeInterval = 2
    private let session: URLSession

    convenience init() {
        self.init(endpoint: Self.bundledEndpoint(), menuURL: Bundle.main.url(forResource: "BlueWireMenu", withExtension: "json"), defaults: .standard)
    }

    init(endpoint: URL?, menuURL: URL?, defaults: UserDefaults) {
        self.endpoint = endpoint
        self.defaults = defaults
        let configuration = URLSessionConfiguration.ephemeral
        configuration.httpShouldSetCookies = false
        configuration.timeoutIntervalForRequest = 15
        session = URLSession(configuration: configuration)
        menu = Self.loadMenu(menuURL)
        if let data = defaults.data(forKey: storageKey),
           let saved = try? JSONDecoder().decode(BlueWireSavedEdition.self, from: data),
           saved.expires > Date(), saved.dispatch.isValid() {
            edition = saved
            dispatch = saved.dispatch
        } else {
            dispatch = Self.houseEdition(menu: menu, at: Date())
        }
    }

    private static func bundledEndpoint() -> URL? {
        if let url = BlueHourServiceConfiguration.bundled()?.endpoint { return url }
        #if DEBUG && targetEnvironment(simulator)
        return URL(string: "ws://localhost:8787/api/dispatch")
        #else
        return nil
        #endif
    }

    private static func loadMenu(_ url: URL?) -> [BlueWireMenuEntry] {
        if let url, let data = try? Data(contentsOf: url),
           let items = try? JSONDecoder().decode([BlueWireMenuEntry].self, from: data), !items.isEmpty {
            return items
        }
        return [BlueWireMenuEntry(title: "The Window Table", detail: "Serve two orders in one shift for the first guests of the evening.", bonus: 45, target: 2)]
    }

    private static func houseEdition(menu: [BlueWireMenuEntry], at date: Date) -> BlueWireDispatch {
        let day = Int(floor(date.timeIntervalSince1970 / 86_400))
        let entry = menu[(day % menu.count + menu.count) % menu.count]
        return BlueWireDispatch(id: "blue-hour-\(day)", title: entry.title, detail: entry.detail, bonus: entry.bonus, target: entry.target)
    }

    func start() {
        guard pulse == nil else { return }
        tick()
        pulse = Task { [weak self] in
            while !Task.isCancelled {
                do { try await Task.sleep(for: .seconds(2)) } catch { return }
                self?.tick()
            }
        }
    }

    func stop() {
        pulse?.cancel()
        pulse = nil
        closeSocket()
        retryDelay = 2
        retryAt = .distantPast
    }

    private func tick() {
        let now = Date()
        if edition?.expires ?? .distantPast <= now {
            edition = nil
            let fallback = Self.houseEdition(menu: menu, at: now)
            if fallback != dispatch { dispatch = fallback }
        }
        guard let endpoint else { return }
        if let socket {
            let isStale = now.timeIntervalSince(receivedAt ?? openedAt) > (online ? 55 : 15)
            if isStale {
                retry(socket)
            } else if now.timeIntervalSince(requestedAt) >= 25 {
                refresh(socket)
            }
        } else if now >= retryAt {
            connect(endpoint)
        }
    }

    private func connect(_ url: URL) {
        let transport = session.webSocketTask(with: url)
        transport.maximumMessageSize = 4096
        socket = transport
        receivedAt = nil
        openedAt = Date()
        transport.resume()
        refresh(transport)
        reader = Task { [weak self] in
            do {
                while !Task.isCancelled {
                    let message = try await transport.receive()
                    guard let self, self.socket === transport else { return }
                    guard case let .string(text) = message, let data = text.data(using: .utf8),
                          let edition = try? JSONDecoder().decode(BlueWireSnapshot.self, from: data), edition.isValid() else {
                        self.retry(transport)
                        return
                    }
                    self.accept(edition)
                }
            } catch {
                self?.retry(transport)
            }
        }
    }

    private func refresh(_ transport: URLSessionWebSocketTask) {
        requestedAt = Date()
        Task { [weak self] in
            do { try await transport.send(.string("subscribe/1")) } catch { self?.retry(transport) }
        }
    }

    private func accept(_ packet: BlueWireSnapshot) {
        let now = Date()
        receivedAt = now
        retryDelay = 2
        if dispatch != packet.dispatch { dispatch = packet.dispatch }
        if !online { online = true }
        let saved = BlueWireSavedEdition(expires: now.addingTimeInterval(Double(packet.validForSeconds)), dispatch: packet.dispatch)
        if edition?.dispatch != saved.dispatch, let data = try? JSONEncoder().encode(saved) {
            defaults.set(data, forKey: storageKey)
        }
        edition = saved
    }

    private func retry(_ transport: URLSessionWebSocketTask) {
        guard socket === transport else { return }
        closeSocket()
        retryAt = Date().addingTimeInterval(retryDelay)
        retryDelay = min(retryDelay * 2, 60)
    }

    private func closeSocket() {
        let previous = socket
        socket = nil
        reader?.cancel()
        reader = nil
        previous?.cancel(with: .goingAway, reason: nil)
        if online { online = false }
    }
}
