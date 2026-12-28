# TryOneLinkUDL

AppsFlyer **Unified Deep Linking (UDL)** の動作確認用サンプルアプリ（iOS / Android）。

## ゴール

[goal.md](./goal.md) に記載のユーザシナリオを満たすこと:

- OneLink 経由で **6 桁のキャンペーンコード**（`deep_link_sub1`）を受け取って画面に表示する
- ランチャー起動時は取得できなかった旨を表示する

## リポジトリ構成

| パス | 内容 |
| --- | --- |
| `ios/` | SwiftUI + AppsFlyer iOS SDK |
| `android/` | Jetpack Compose + AppsFlyer Android SDK |
| `docs/ONELINK.md` | リンクパラメータ設計 |
| `docs/SETUP.md` | ビルド手順 |

## クイックスタート

人間が AppsFlyer / OneLink をまだ設定していない場合は、まず [Human 向け Issue](https://github.com/tfandkusu/TryOneLinkUDL/issues) を確認してください。

設定後は [docs/SETUP.md](./docs/SETUP.md) に従ってビルドします。Cloud Agent で Dev Key を渡す場合は [docs/CLOUD_AGENT_SECRETS.md](./docs/CLOUD_AGENT_SECRETS.md) を参照してください。検証手順は [docs/VERIFICATION.md](./docs/VERIFICATION.md) です。

## ライセンス

[LICENSE](./LICENSE)