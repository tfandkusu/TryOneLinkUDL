# 進捗（エージェント）

## 完了

- iOS / Android サンプルアプリ（`com.tfandkusu.toludl`、UDL `deep_link_value` = `toludl://open?campaign_code=…`）
- ビルド検証: ローカル + GitHub Actions（[PR #1](https://github.com/tfandkusu/TryOneLinkUDL/pull/1) CI グリーン）
- **3 シナリオ録画**（ローカル `.artifacts/` または Cloud Agent の `/opt/cursor/artifacts/`）:
  - `./scripts/record-ios-scenario1-onelink.sh` / `record-ios-scenario2-3.sh`
  - `./scripts/record-android-scenario1-onelink.sh` / `record-android-scenario2-3.sh`（`REQUIRE_KVM=0` + エミュレータ or 実機）
- **検証 Issue**:
  - iOS: [#19](https://github.com/tfandkusu/TryOneLinkUDL/issues/19)（動画 3 本）
  - Android: [#7](https://github.com/tfandkusu/TryOneLinkUDL/issues/7)（動画 3 本・更新済み）
- `gh` **v2.99+** の `--attach` で動画投稿（`gh-create-verification-*.sh`）

## ブロック中

- 特になし（Human Issue は必要に応じてクローズ済みを参照）

## マージ済み

- [PR #4](https://github.com/tfandkusu/TryOneLinkUDL/pull/4) Android 検証スクリプト・検証 Issue 用 `gh` コマンド

## 次のステップ（Human 完了後）

1. `GH_TOKEN` 設定後: `./scripts/gh-create-human-issue.sh`（AppsFlyer）と、必要なら `./scripts/gh-create-platform-issue.sh`（[macOS / Ubuntu の選択](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml)）
2. `./scripts/apply-cloud-secrets.sh`（Cloud Agent シークレット）
3. OneLink 経由 UDL でシナリオ 1–3 を iOS / Android それぞれ録画
4. [iOS](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_ios.yml) / [Android](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_android.yml) 検証 Issue に動画を添付