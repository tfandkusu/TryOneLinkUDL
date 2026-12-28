import Foundation

@MainActor
final class CampaignCodeStore: ObservableObject {
    enum DisplayState: Equatable {
        case loading
        case received(String)
        case notReceived
    }

    @Published private(set) var state: DisplayState = .loading
    private var didReceiveDeepLink = false

    func applyDeepLinkCampaignCode(_ code: String?) {
        didReceiveDeepLink = true
        if let code {
            state = .received(code)
        } else {
            state = .notReceived
        }
    }

    /// ランチャー起動など、UDL コールバックが来ない場合に「未取得」と確定する。
    func finalizeIfNoDeepLink(timeoutNanoseconds: UInt64 = 2_000_000_000) async {
        try? await Task.sleep(nanoseconds: timeoutNanoseconds)
        guard !didReceiveDeepLink, case .loading = state else { return }
        state = .notReceived
    }
}