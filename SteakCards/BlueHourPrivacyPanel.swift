import SafariServices
import SwiftUI

struct BlueHourPrivacyPanel: View {
    @State private var showsBrowser = false
    private let policyURL = BlueHourServiceConfiguration.privacyPolicyURL

    var body: some View {
        VStack(spacing: 0) {
            BHModalHeader(kicker: "Club office", title: "Privacy Policy")
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            BHRule().padding(.horizontal, 20)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let host = policyURL.host {
                        Label(host, systemImage: "globe")
                            .font(BHType.body(16))
                            .foregroundStyle(BHInk.muted)
                            .accessibilityIdentifier("privacy.host")
                    }
                    BHAction(title: "Open Privacy Policy", symbol: "arrow.up.right") { showsBrowser = true }
                        .accessibilityLabel("Open Privacy Policy")
                }
                .frame(maxWidth: 620, alignment: .leading)
                .padding(20)
                .frame(maxWidth: .infinity)
            }
        }
        .foregroundStyle(BHInk.white)
        .background(BHInk.base.ignoresSafeArea())
        .sheet(isPresented: $showsBrowser) {
            BlueHourPolicyBrowser(url: policyURL)
                .ignoresSafeArea()
        }
    }
}

private struct BlueHourPolicyBrowser: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> SFSafariViewController {
        let browser = SFSafariViewController(url: url)
        browser.dismissButtonStyle = .close
        return browser
    }

    func updateUIViewController(_ browser: SFSafariViewController, context: Context) {}
}
