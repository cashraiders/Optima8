import SwiftUI
import UIKit
@preconcurrency import WebKit

struct BlueHourOnlinePane: View {
    let url: URL
    let returnToGame: () -> Void
    @State private var isLoading = true

    var body: some View {
        VStack(spacing: 0) {
            BlueHourWebSurface(url: url, isLoading: $isLoading, onFailure: returnToGame)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .foregroundStyle(BHInk.white)
        .background(BHInk.base.ignoresSafeArea())
    }
}

@MainActor
private struct BlueHourWebSurface: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    let onFailure: () -> Void

    func makeCoordinator() -> BrowserCoordinator {
        BrowserCoordinator(isLoading: $isLoading, onFailure: onFailure)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .nonPersistent()
        configuration.allowsInlineMediaPlayback = true
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true
        context.coordinator.webView = webView
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(context.coordinator, action: #selector(BrowserCoordinator.reload), for: .valueChanged)
        webView.scrollView.refreshControl = refreshControl
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        context.coordinator.load(url)
    }

    static func dismantleUIView(_ webView: WKWebView, coordinator: BrowserCoordinator) {
        coordinator.webView = nil
        webView.navigationDelegate = nil
        webView.uiDelegate = nil
        webView.stopLoading()
    }

    final class BrowserCoordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        weak var webView: WKWebView?
        private let isLoading: Binding<Bool>
        private let onFailure: () -> Void
        private var configuredURL: URL?
        private var initialNavigation: WKNavigation?
        private var hasLoadedPage = false
        private var failed = false

        init(isLoading: Binding<Bool>, onFailure: @escaping () -> Void) {
            self.isLoading = isLoading
            self.onFailure = onFailure
        }

        func load(_ url: URL) {
            guard let webView, url != configuredURL else { return }
            configuredURL = url
            hasLoadedPage = false
            failed = false
            initialNavigation = nil
            guard Self.permits(url) else {
                Task { @MainActor in
                    if configuredURL == url { fail() }
                }
                return
            }
            initialNavigation = webView.load(URLRequest(url: url, timeoutInterval: 12))
        }

        @objc func reload() {
            guard webView?.reload() != nil else {
                webView?.scrollView.refreshControl?.endRefreshing()
                return
            }
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            isLoading.wrappedValue = true
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            hasLoadedPage = true
            finishLoading()
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: any Error) {
            navigationFailed(navigation, error: error)
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: any Error) {
            navigationFailed(navigation, error: error)
        }

        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            fail()
        }

        func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction) async -> WKNavigationActionPolicy {
            action.request.url.map(Self.permits) == true ? .allow : .cancel
        }

        func webView(_ webView: WKWebView, decidePolicyFor response: WKNavigationResponse) async -> WKNavigationResponsePolicy {
            if response.isForMainFrame, !hasLoadedPage,
               let http = response.response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
                fail()
                return .cancel
            }
            return .allow
        }

        func webView(
            _ webView: WKWebView,
            createWebViewWith configuration: WKWebViewConfiguration,
            for action: WKNavigationAction,
            windowFeatures: WKWindowFeatures
        ) -> WKWebView? {
            if action.navigationType == .linkActivated, action.request.url.map(Self.permits) == true {
                webView.load(action.request)
            }
            return nil
        }

        private static func permits(_ url: URL) -> Bool {
            url.scheme?.lowercased() == "https" && url.host?.isEmpty == false && url.user == nil && url.password == nil
        }

        private func navigationFailed(_ navigation: WKNavigation?, error: any Error) {
            let failure = error as NSError
            guard failure.domain != NSURLErrorDomain || failure.code != NSURLErrorCancelled else { return }
            finishLoading()
            if let navigation, navigation === initialNavigation, !hasLoadedPage { fail() }
        }

        private func finishLoading() {
            isLoading.wrappedValue = false
            webView?.scrollView.refreshControl?.endRefreshing()
        }

        private func fail() {
            guard webView != nil, !failed else { return }
            failed = true
            finishLoading()
            onFailure()
        }
    }
}
