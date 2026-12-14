import Combine
import Foundation
import Network

@MainActor
final class BlueHourLaunchRouter: ObservableObject {
    enum Surface: Equatable {
        case launching
        case game
        case online(URL)
    }

    @Published private(set) var surface = Surface.launching
    private let networkMonitor = NWPathMonitor()
    private var networkUnavailable = false

    init() {
        networkMonitor.pathUpdateHandler = { [weak self] path in
            let unavailable = path.status == .unsatisfied
            Task { @MainActor [weak self] in
                self?.updateNetwork(unavailable: unavailable)
            }
        }
        networkMonitor.start(queue: DispatchQueue(label: "BlueHour.LaunchNetwork"))
    }

    func start() async {
        guard surface == .launching else { return }
        async let destination = startupURL()
        try? await Task.sleep(for: .milliseconds(1050))
        let url = await destination
        guard !Task.isCancelled, surface == .launching else { return }
        if let url, !networkUnavailable, !BlueHourServiceConfiguration.isPrivacyPage(url) {
            surface = .online(url)
        } else {
            showGame()
        }
    }

    func showGame() {
        surface = .game
        networkMonitor.cancel()
    }

    private func startupURL() async -> URL? {
        await withTaskGroup(of: URL?.self) { tasks in
            tasks.addTask { try? await BlueHourRemoteService().configuredURL() }
            tasks.addTask {
                try? await Task.sleep(for: .seconds(7))
                return nil
            }
            let result = await tasks.next() ?? nil
            tasks.cancelAll()
            return result
        }
    }

    private func updateNetwork(unavailable: Bool) {
        networkUnavailable = unavailable
        if unavailable, case .online = surface { showGame() }
    }

    deinit {
        networkMonitor.cancel()
    }
}
