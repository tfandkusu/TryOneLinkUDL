import SwiftUI

struct ContentView: View {
    @ObservedObject var store: CampaignCodeStore

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("AppsFlyer UDL")
                    .font(.title2.bold())
                statusView
                Spacer()
            }
            .padding()
            .navigationTitle("キャンペーンコード")
        }
        .task {
            let timeout: UInt64 = AppsFlyerConfig.isConfigured ? 2_000_000_000 : 800_000_000
            await store.finalizeIfNoDeepLink(timeoutNanoseconds: timeout)
        }
    }

    @ViewBuilder
    private var statusView: some View {
        switch store.state {
        case .loading:
            ProgressView("ディープリンクを確認中…")
        case .received(let code):
            VStack(spacing: 8) {
                Text("受け取ったキャンペーンコード")
                    .font(.headline)
                Text(code)
                    .font(.system(size: 36, weight: .bold, design: .monospaced))
                    .accessibilityIdentifier("campaignCode")
            }
        case .notReceived:
            VStack(spacing: 8) {
                Text("キャンペーンコードは取得できませんでした")
                    .font(.headline)
                    .multilineTextAlignment(.center)
                Text("ランチャーからの起動、またはリンクにコードが含まれていない可能性があります。")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .accessibilityIdentifier("campaignCodeMissing")
        }
    }
}

#Preview {
    ContentView(store: CampaignCodeStore())
}