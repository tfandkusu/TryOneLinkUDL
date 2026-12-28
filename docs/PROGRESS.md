# 進捗（エージェント）

## 完了

- iOS / Android サンプルアプリ（`com.tfandkusu.toludl`、UDL `deep_link_value` = `toludl://open?campaign_code=…`）
- ビルド検証: ローカル + GitHub Actions（[PR #1](https://github.com/tfandkusu/TryOneLinkUDL/pull/1) CI グリーン）
- iOS 暫定録画（`./scripts/record-ios-scenario2-3.sh`）:
  - `/opt/cursor/artifacts/ios-scenario2-custom-scheme-XYZ789.mp4`（シナリオ 2・カスタムスキーム）
  - `/opt/cursor/artifacts/ios-scenario3-launcher-no-code.mp4`（シナリオ 3）
- iOS 修正: SwiftUI `.onOpenURL` で `toludl://` を受信（PR #2 ブランチ）

## ブロック中

- Issue 作成は環境の **`GH_TOKEN`** + `./scripts/gh-create-human-issue.sh`（[GITHUB_CLI.md](./GITHUB_CLI.md)）。未設定セッションでは 403
- `APPSFLYER_DEV_KEY` 未設定 → **OneLink 経由の UDL（シナリオ 1・2 本番）** は未実施
- **Android 録画**: 方針は **Ubuntu nested KVM**（別 Environment）。macOS 現行セッションではエミュレータ不可 → [KVM_UBUNTU_CLOUD_AGENT.md](./KVM_UBUNTU_CLOUD_AGENT.md)

## マージ済み

- [PR #4](https://github.com/tfandkusu/TryOneLinkUDL/pull/4) Android 検証スクリプト・検証 Issue 用 `gh` コマンド
- [PR #5](https://github.com/tfandkusu/TryOneLinkUDL/pull/5) Ubuntu nested KVM 環境セットアップ（ドラフトビルド `bld-92790e13` 成功）
- [PR #6](https://github.com/tfandkusu/TryOneLinkUDL/pull/6) 環境 install の作業ディレクトリ修正

## 進行中

- Android 録画ワーカー `bc-0ad9ce7d`（KVM ビルド `bld-92790e13` 上）

## 次のステップ（Human 完了後）

1. `GH_TOKEN` 設定後: `./scripts/gh-create-human-issue.sh`（AppsFlyer）と、必要なら `./scripts/gh-create-platform-issue.sh`（[macOS / Ubuntu の選択](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml)）
2. `./scripts/apply-cloud-secrets.sh`（Cloud Agent シークレット）
3. OneLink 経由 UDL でシナリオ 1–3 を iOS / Android それぞれ録画
4. [iOS](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_ios.yml) / [Android](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_android.yml) 検証 Issue に動画を添付