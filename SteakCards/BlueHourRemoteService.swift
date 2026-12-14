import Foundation

struct BlueHourRemoteService: Sendable {
    private struct ResourceLink: Decodable {
        let url: URL
    }

    func configuredURL() async throws -> URL {
        guard let endpoint = BlueHourServiceConfiguration.bundled()?.configURL else {
            throw URLError(.badURL)
        }

        let configuration = URLSessionConfiguration.ephemeral
        configuration.timeoutIntervalForRequest = 8
        configuration.timeoutIntervalForResource = 12
        configuration.httpShouldSetCookies = false
        let session = URLSession(configuration: configuration, delegate: BlueHourSecureRedirects(), delegateQueue: nil)
        defer { session.invalidateAndCancel() }

        let documentURL = try await decodeLink(at: endpoint, using: session)
        let destination = try await decodeLink(at: documentURL, using: session)
        let (bytes, response) = try await session.bytes(from: destination)
        defer { bytes.task.cancel() }
        return try confirmedURL(response)
    }

    private func decodeLink(at url: URL, using session: URLSession) async throws -> URL {
        let (bytes, response) = try await session.bytes(from: url)
        defer { bytes.task.cancel() }
        _ = try confirmedURL(response)
        let maximumBytes = 16_384
        guard response.expectedContentLength <= maximumBytes else {
            throw URLError(.dataLengthExceedsMaximum)
        }
        var data = Data()
        for try await byte in bytes {
            guard data.count < maximumBytes else { throw URLError(.dataLengthExceedsMaximum) }
            data.append(byte)
        }
        let link = try JSONDecoder().decode(ResourceLink.self, from: data).url
        guard BlueHourSecureRedirects.permits(link) else { throw URLError(.unsupportedURL) }
        return link
    }

    private func confirmedURL(_ response: URLResponse) throws -> URL {
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode),
              let url = http.url, BlueHourSecureRedirects.permits(url) else {
            throw URLError(.badServerResponse)
        }
        return url
    }
}

private final class BlueHourSecureRedirects: NSObject, URLSessionTaskDelegate {
    static func permits(_ url: URL) -> Bool {
        url.scheme?.lowercased() == "https" && url.host?.isEmpty == false && url.user == nil && url.password == nil
    }

    func urlSession(
        _ session: URLSession,
        task: URLSessionTask,
        willPerformHTTPRedirection response: HTTPURLResponse,
        newRequest request: URLRequest,
        completionHandler: @escaping @Sendable (URLRequest?) -> Void
    ) {
        completionHandler(request.url.map(Self.permits) == true ? request : nil)
    }
}
