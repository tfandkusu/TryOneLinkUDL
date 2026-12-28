import AppsFlyerLib
import Foundation

enum CampaignCode {
    private static let pattern = #"^[A-Z0-9]{6}$"#

    /// UDL で受け取るキャンペーンコード（大文字英字・数字 6 桁）。OneLink では `deep_link_sub1` に載せる想定。
    static func parse(from deepLink: DeepLink?) -> String? {
        guard let deepLink else { return nil }
        let candidates: [String?] = [
            deepLink.clickEvent["deep_link_sub1"] as? String,
            deepLink.deeplinkValue,
            deepLink.clickEvent["deep_link_value"] as? String,
        ]
        for raw in candidates {
            guard let raw, isValid(raw) else { continue }
            return raw
        }
        return nil
    }

    static func isValid(_ value: String) -> Bool {
        value.range(of: pattern, options: .regularExpression) != nil
    }
}