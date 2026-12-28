# OneLink / UDL 設計（goal.md 合意仕様）

## キャンペーンコード

- 形式: 大文字英字または数字のみ、**6 桁**
- アプリ ID: `com.tfandkusu.toludl`（iOS Bundle ID / Android `applicationId`）

## `deep_link_value`（カスタムスキーム URI）

Universal Links / App Links は**必須にしない**。UDL の `deep_link_value` に次の URI を載せる。

```
toludl://open?campaign_code=ABC123
```

| 要素 | 値 |
| --- | --- |
| スキーム | `toludl` |
| ホスト | `open`（パス `/open` 相当） |
| クエリ | `campaign_code` = 6 桁英数字 |

### OneLink URL 例

`deep_link_value` は URL エンコードされる。

```
https://<SUBDOMAIN>.onelink.me/<TEMPLATE>?pid=af_test&c=udl_demo&deep_link_value=toludl%3A%2F%2Fopen%3Fcampaign_code%3DABC123
```

## アプリ側の挙動

| シナリオ | 期待表示 |
| --- | --- |
| Deferred / Direct（UDL） | `ABC123` |
| カスタムスキーム直接起動 | 同上 |
| ランチャー起動 | 「キャンペーンコードは取得できませんでした」 |

## 動画 Issue（成果物）

- **iOS 用・Android 用で Issue を2つ**作成する
- 各 Issue に **3 シナリオすべて**の証跡（動画はシナリオごとに最大 3 本可）