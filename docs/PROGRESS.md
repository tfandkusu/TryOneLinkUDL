# 進捗（エージェント）

## 完了

- iOS / Android サンプルアプリ（`com.tfandkusu.toludl`、UDL `deep_link_value` = `toludl://open?campaign_code=…`）
- ビルド検証: ローカル + GitHub Actions（[PR #1](https://github.com/tfandkusu/TryOneLinkUDL/pull/1) CI グリーン）
- iOS 暫定録画（`./scripts/record-ios-scenario2-3.sh`）:
  - `/opt/cursor/artifacts/ios-scenario2-custom-scheme-XYZ789.mp4`（シナリオ 2・カスタムスキーム）
  - `/opt/cursor/artifacts/ios-scenario3-launcher-no-code.mp4`（シナリオ 3）
- iOS 修正: SwiftUI `.onOpenURL` で `toludl://` を受信（PR #2 ブランチ）

## ブロック中

- [#1 マージ済み](https://github.com/tfandkusu/TryOneLinkUDL/pull/1)。Issue 作成は環境の **`GH_TOKEN`** + `./scripts/gh-create-human-issue.sh`（[GITHUB_CLI.md](./GITHUB_CLI.md)）。未設定セッションでは 403
- `APPSFLYER_DEV_KEY` 未設定 → **OneLink 経由の UDL（シナリオ 1・2 本番）** は未実施
- macOS クラウド VM では Android エミュレータが HVF 制約で起動不可 → `./scripts/record-android-scenario2-3.sh` は **KVM 付き Ubuntu** 用
- **調査結果（Ubuntu 汎用 Cloud VM）**: `/dev/kvm` なし → エミュレータ録画は **nested 仮想化有効な Environment** または **実機 + adb** が必要（Human Issue で方針確認可）

## 次のステップ（Human 完了後）

1. `GH_TOKEN` 設定後: `./scripts/gh-create-human-issue.sh`（AppsFlyer）と、必要なら `./scripts/gh-create-platform-issue.sh`（[macOS / Ubuntu の選択](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml)）
2. `./scripts/apply-cloud-secrets.sh`（Cloud Agent シークレット）
3. OneLink 経由 UDL でシナリオ 1–3 を iOS / Android それぞれ録画
4. [iOS](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_ios.yml) / [Android](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_android.yml) 検証 Issue に動画を添付