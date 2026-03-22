import AppTrackingTransparency

enum ATTManager {
    static func requestIfNeeded() {
        guard ATTrackingManager.trackingAuthorizationStatus == .notDetermined else { return }
        Task {
            try? await Task.sleep(for: .seconds(1))
            await ATTrackingManager.requestTrackingAuthorization()
        }
    }
}
