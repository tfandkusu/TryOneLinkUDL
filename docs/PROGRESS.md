# 進捗（エージェント）

## 完了

- iOS / Android サンプルアプリ（AppsFlyer UDL + `deep_link_sub1` パース）
- ビルド検証: iOS Simulator / `./gradlew assembleDebug test`
- シナリオ 3（ランチャー起動）の iOS 画面録画（キー未設定時の「未取得」表示）

## ブロック中

- GitHub トークンに Issue 作成権限がないため、`Human` / 検証 Issue は **リポジトリの Issue テンプレート** から手動作成が必要
- AppsFlyer Dev Key・OneLink ホスト・署名情報が未設定のため、Deferred / Direct の実リンク検証と本番動画は未実施

## 次のステップ（Human 完了後）

1. `Secrets.xcconfig` / `local.properties` に Dev Key を設定（リポジトリ外）
2. entitlements / manifest の OneLink ホストを実値に更新
3. 3 シナリオを録画し「UDL 動作確認レポート」Issue に動画を添付