# TryOneLinkUDL（ToL UDL）

AppsFlyer **Unified Deep Linking (UDL)** の動作確認用サンプル（iOS / Android）。仕様は [goal.md](./goal.md)。

## 要点

- アプリ ID: `com.tfandkusu.toludl`
- UDL の `deep_link_value`: `toludl://open?campaign_code=ABC123`（6 桁 `[A-Z0-9]`）
- カスタムスキームのみ（Universal Links / App Links 非必須）

## 構成

| パス | 内容 |
| --- | --- |
| `ios/` | SwiftUI + AppsFlyer iOS SDK |
| `android/` | Jetpack Compose + AppsFlyer Android SDK |
| `docs/ONELINK.md` | リンク設計 |
| `docs/VERIFICATION.md` | 検証・動画 Issue 手順 |

## 次のステップ

1. [PR #1](https://github.com/tfandkusu/TryOneLinkUDL/pull/1) をマージ
2. **Human** Issue テンプレートで AppsFlyer 設定を依頼
3. [docs/CLOUD_AGENT_SECRETS.md](./docs/CLOUD_AGENT_SECRETS.md) で Dev Key を Cloud Agent に登録

[docs/SETUP.md](./docs/SETUP.md) 参照。