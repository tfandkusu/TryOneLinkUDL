# OneLink / UDL 設計

## キャンペーンコード

- 形式: 大文字英字または数字のみ、**6 桁**（例: `PROMO1` は不可、`PR0M01` は可）
- OneLink パラメータ: **`deep_link_sub1`** に載せる（Deferred / Direct とも UDL で取得可能）
- 代替として `deep_link_value` に同形式の文字列だけを入れてもアプリは認識する

### サンプル URL

`pid` や `c` はアトリビューション用。アプリが読むのは `deep_link_sub1` のみ。

```
https://YOUR_SUBDOMAIN.onelink.me/ABCD?pid=af_test&c=udl_demo&deep_link_sub1=ABC123
```

## アプリ側の挙動

| シナリオ | 期待表示 |
| --- | --- |
| インストール済み + リンク起動 | `ABC123` などコード表示 |
| 未インストール + リンク → インストール → 初回起動（Deferred） | 同上 |
| ランチャーアイコン起動 | 「キャンペーンコードは取得できませんでした」 |

## ダッシュボード作業（人間）

1. OneLink テンプレートを作成し iOS / Android のアプリ ID・パッケージを紐付け
2. 上記サブドメインを entitlements（iOS）と `AndroidManifest` の App Links に反映
3. iOS Universal Links / Android App Links の検証（AppsFlyer の手順に従う）
4. **ストア未公開**のため、Deferred 確認は AppsFlyer のテスト手順（リンククリック後に開発ビルドを端末へインストール）で代替

詳細は [AppsFlyer: Unified Deep Linking](https://dev.appsflyer.com/hc/docs/unified-deep-linking-udl) を参照。