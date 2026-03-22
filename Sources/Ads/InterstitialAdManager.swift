import GoogleMobileAds
import UIKit

@Observable
final class InterstitialAdManager: NSObject, FullScreenContentDelegate {
    private var interstitialAd: InterstitialAd?
    private(set) var isReady: Bool = false

    override init() {
        super.init()
        loadAd()
    }

    func loadAd() {
        isReady = false
        InterstitialAd.load(with: AdUnitID.interstitial) { [weak self] ad, error in
            guard let self else { return }
            if let error {
                print("Failed to load interstitial ad: \(error.localizedDescription)")
                return
            }
            interstitialAd = ad
            interstitialAd?.fullScreenContentDelegate = self
            isReady = true
        }
    }

    func showAd() {
        guard let ad = interstitialAd,
              let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootVC = windowScene.windows.first?.rootViewController
        else {
            loadAd()
            return
        }
        ad.present(from: rootVC)
    }

    // MARK: - FullScreenContentDelegate

    nonisolated func adDidDismissFullScreenContent(_: FullScreenPresentingAd) {
        Task { @MainActor in
            self.loadAd()
        }
    }

    nonisolated func ad(_: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError _: Error) {
        Task { @MainActor in
            self.loadAd()
        }
    }
}
