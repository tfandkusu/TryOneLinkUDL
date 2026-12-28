import Foundation

enum AppsFlyerConfig {
    static var devKey: String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: "AppsFlyerDevKey") as? String,
              !value.isEmpty,
              !value.contains("YOUR_")
        else {
            return ""
        }
        return value
    }

    static var appleAppID: String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: "AppleAppID") as? String,
              !value.isEmpty,
              !value.contains("YOUR_")
        else {
            return ""
        }
        return value
    }

    static var isConfigured: Bool {
        !devKey.isEmpty && !appleAppID.isEmpty
    }
}