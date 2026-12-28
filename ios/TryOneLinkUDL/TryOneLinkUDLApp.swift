import SwiftUI

@main
struct TryOneLinkUDLApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var campaignCodeStore = CampaignCodeStore()

    var body: some Scene {
        WindowGroup {
            ContentView(store: campaignCodeStore)
                .onAppear {
                    appDelegate.campaignCodeStore = campaignCodeStore
                }
        }
    }
}