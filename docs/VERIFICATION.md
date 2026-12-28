# UDL 3 シナリオ検証手順

前提: [docs/SETUP.md](./SETUP.md) と Human Issue で共有された Dev Key・OneLink ホストが設定済みであること。

## テスト用リンク

キャンペーンコード `ABC123` の例:

```
https://<SUBDOMAIN>.onelink.me/<TEMPLATE_ID>?pid=af_test&c=udl_demo&deep_link_sub1=ABC123
```

## シナリオ 1: 未インストール + ディープリンク（Deferred）

ストア未公開のため、AppsFlyer の推奨テストフローに従う。

### iOS（開発ビルド）

1. 端末／シミュレータからアプリを削除する
2. Safari で上記 OneLink を開く（ストアまたは中間ページが表示されれば OK）
3. Xcode から同じ Bundle ID のビルドをインストールし、初回起動する
4. **期待:** 画面に `ABC123` が表示される（数秒以内）

### Android

1. `adb uninstall com.tfandkusu.tryonelinkudl`
2. Chrome で OneLink を開く
3. `adb install app/build/outputs/apk/debug/app-debug.apk` のあと起動
4. **期待:** `ABC123` 表示

## シナリオ 2: インストール済み + ディープリンク（Direct）

1. アプリをインストール済みの状態にする
2. メール／メモ等から OneLink をタップ（iOS: Universal Link、Android: App Link）
3. **期待:** アプリが前面になり `ABC123` が表示される

## シナリオ 3: ランチャー起動

1. OneLink を開かず、ホーム画面のアイコンから起動
2. **期待:** 「キャンペーンコードは取得できませんでした」

## 録画

各シナリオを 1 本ずつ、または 1 本にまとめて画面録画し、GitHub Issue「UDL 動作確認レポート」に添付する。

## トラブルシュート

| 症状 | 確認 |
| --- | --- |
| 常に未取得 | Dev Key / `start()` のタイミング、`Secrets` 設定 |
| Direct のみ失敗 | Associated Domains / App Links のホスト一致、`autoVerify` |
| Deferred のみ失敗 | リンククリックからインストールまで 15 分以内、同一端末 |
| コードが invalid | `deep_link_sub1` が 6 桁 `[A-Z0-9]` か |