import AppsFlyerLib
import UIKit

final class AppDelegate: NSObject, UIApplicationDelegate {
    var campaignCodeStore: CampaignCodeStore?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        guard AppsFlyerConfig.isConfigured else {
            NSLog("[TryOneLinkUDL] AppsFlyer keys missing — fill ios/Config/Secrets.xcconfig")
            return true
        }

        let appsFlyer = AppsFlyerLib.shared()
        appsFlyer.appsFlyerDevKey = AppsFlyerConfig.devKey
        appsFlyer.appleAppID = AppsFlyerConfig.appleAppID
        appsFlyer.deepLinkDelegate = self
        appsFlyer.isDebug = true
        return true
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        guard AppsFlyerConfig.isConfigured else { return }
        AppsFlyerLib.shared().start()
    }

    func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        guard let code = CampaignCode.parse(fromDeepLinkValue: url.absoluteString) else {
            return false
        }
        Task { @MainActor in
            campaignCodeStore?.applyDeepLinkCampaignCode(code)
        }
        return true
    }
}

extension AppDelegate: DeepLinkDelegate {
    func didResolveDeepLink(_ result: DeepLinkResult) {
        Task { @MainActor in
            switch result.status {
            case .notFound, .failure:
                campaignCodeStore?.applyDeepLinkCampaignCode(nil)
                return
            case .found:
                break
            @unknown default:
                campaignCodeStore?.applyDeepLinkCampaignCode(nil)
                return
            }
            let code = CampaignCode.parse(from: result.deepLink)
            campaignCodeStore?.applyDeepLinkCampaignCode(code)
        }
    }
}