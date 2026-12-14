import Foundation

struct BlueHourServiceConfiguration: Decodable {
    static let privacyPolicyURL = URL(string: "https://www.freeprivacypolicy.com/live/7e68992a-1d06-4144-8e2f-350c1a3459b3")!
    let endpoint: URL

    static func bundled(in bundle: Bundle = .main) -> Self? {
        guard let file = bundle.url(forResource: "BlueWireHost", withExtension: "json"),
              let data = try? Data(contentsOf: file),
              let configuration = try? JSONDecoder().decode(Self.self, from: data),
              configuration.endpoint.scheme == "wss",
              configuration.endpoint.host?.isEmpty == false,
              configuration.endpoint.user == nil,
              configuration.endpoint.password == nil,
              configuration.endpoint.path == "/api/dispatch" else { return nil }
        return configuration
    }

    var configURL: URL? {
        guard var components = URLComponents(url: endpoint, resolvingAgainstBaseURL: false) else { return nil }
        components.scheme = "https"
        components.path = "/api/config"
        components.query = nil
        components.fragment = nil
        return components.url
    }

    static func isPrivacyPage(_ url: URL) -> Bool {
        let policy = privacyPolicyURL
        let separators = CharacterSet(charactersIn: "/")
        return url.scheme?.lowercased() == policy.scheme &&
            url.host?.lowercased() == policy.host &&
            (url.port == nil || url.port == 443) &&
            url.path.trimmingCharacters(in: separators) == policy.path.trimmingCharacters(in: separators)
    }
}
