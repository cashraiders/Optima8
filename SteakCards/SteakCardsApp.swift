import SwiftUI

@main
struct BlueHourSteakClubApp: App {
    @StateObject private var launchRouter = BlueHourLaunchRouter()

    var body: some Scene {
        WindowGroup {
            Group {
                switch launchRouter.surface {
                case .launching:
                    BHSplashSheet()
                case .game:
                    BHClubDoor()
                case .online(let url):
                    BlueHourOnlinePane(url: url, returnToGame: launchRouter.showGame)
                }
            }
            .environment(\.locale, Locale(identifier: "en_US"))
            .preferredColorScheme(.dark)
            .task { await launchRouter.start() }
        }
    }
}
