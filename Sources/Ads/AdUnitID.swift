import Foundation

enum AdUnitID {
    static var interstitial: String {
        #if DEBUG
            "ca-app-pub-3940256099942544/4411468910"
        #else
            "ca-app-pub-9569882864362674/3064174501"
        #endif
    }
}
