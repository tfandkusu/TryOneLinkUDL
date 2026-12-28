# 進捗（エージェント）

## 完了

- iOS / Android サンプルアプリ（`com.tfandkusu.toludl`、UDL `deep_link_value` = `toludl://open?campaign_code=…`）
- ビルド検証: ローカル + GitHub Actions（[PR #1](https://github.com/tfandkusu/TryOneLinkUDL/pull/1) CI グリーン）
- iOS 暫定録画: `/opt/cursor/artifacts/ios-custom-scheme-direct-and-launcher.mp4`（`toludl://` Direct + ランチャー未取得）

## ブロック中

- [#1 マージ済み](https://github.com/tfandkusu/TryOneLinkUDL/pull/1)。Issue 作成は環境の **`GH_TOKEN`** + `./scripts/gh-create-human-issue.sh`（[GITHUB_CLI.md](./GITHUB_CLI.md)）。未設定セッションでは 403
- `APPSFLYER_DEV_KEY` 未設定 → **OneLink 経由の UDL（シナリオ 1・2 本番）** は未実施
- macOS クラウド VM では Android エミュレータが HVF 制約で起動不可（Ubuntu/KVM または実機が必要）

## 次のステップ（Human 完了後）

1. `GH_TOKEN` 設定後: `./scripts/gh-create-human-issue.sh`（AppsFlyer）と、必要なら `./scripts/gh-create-platform-issue.sh`（[macOS / Ubuntu の選択](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml)）
2. `./scripts/apply-cloud-secrets.sh`（Cloud Agent シークレット）
3. OneLink 経由 UDL でシナリオ 1–3 を iOS / Android それぞれ録画
4. [iOS](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_ios.yml) / [Android](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_android.yml) 検証 Issue に動画を添付