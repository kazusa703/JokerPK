import GoogleMobileAds
import SwiftUI

@main
struct JokerPKApp: App {
    init() {
        MobileAds.shared.start()
    }

    var body: some Scene {
        WindowGroup {
            HomeView()
        }
    }
}
