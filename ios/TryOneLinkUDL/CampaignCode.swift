import AppsFlyerLib
import Foundation

enum CampaignCode {
    private static let pattern = #"^[A-Z0-9]{6}$"#
    static let deepLinkScheme = "toludl"
    static let deepLinkHost = "open"
    static let queryParameterName = "campaign_code"

    /// UDL の `deep_link_value` に載せた `toludl://open?campaign_code=XXXXXX` から取得する。
    static func parse(from deepLink: DeepLink?) -> String? {
        guard let deepLink else { return nil }
        let candidates: [String?] = [
            deepLink.deeplinkValue,
            deepLink.clickEvent["deep_link_value"] as? String,
        ]
        for raw in candidates {
            guard let raw, let code = parse(fromDeepLinkValue: raw) else { continue }
            return code
        }
        return nil
    }

    static func parse(fromDeepLinkValue value: String) -> String? {
        guard let url = URL(string: value),
              url.scheme?.lowercased() == deepLinkScheme,
              url.host?.lowercased() == deepLinkHost
        else {
            return nil
        }
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let code = components.queryItems?.first(where: { $0.name == queryParameterName })?.value,
              isValid(code)
        else {
            return nil
        }
        return code
    }

    static func isValid(_ value: String) -> Bool {
        value.range(of: pattern, options: .regularExpression) != nil
    }
}