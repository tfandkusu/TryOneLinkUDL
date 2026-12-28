# 進捗（エージェント）

## 完了

- iOS / Android サンプルアプリ（`com.tfandkusu.toludl`、UDL `deep_link_value` = `toludl://open?campaign_code=…`）
- ビルド検証: ローカル + GitHub Actions（[PR #1](https://github.com/tfandkusu/TryOneLinkUDL/pull/1) CI グリーン）
- シナリオ 3（ランチャー起動）の iOS 画面録画（キー未設定時の「未取得」表示）

## ブロック中

- [#1 マージ済み](https://github.com/tfandkusu/TryOneLinkUDL/pull/1)。エージェントは **Issue を自動作成できない**（403）ため、[Human テンプレート](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_appsflyer_setup.yml) は **手動作成**が必要
- `APPSFLYER_DEV_KEY` 未設定 → **OneLink 経由の UDL（シナリオ 1・2 本番）** は未実施
- macOS クラウド VM では Android エミュレータが HVF 制約で起動不可（Ubuntu/KVM または実機が必要）

## 次のステップ（Human 完了後）

1. `Secrets.xcconfig` / `local.properties` に Dev Key を設定（リポジトリ外）
2. entitlements / manifest の OneLink ホストを実値に更新
3. 3 シナリオを録画し「UDL 動作確認レポート」Issue に動画を添付