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

1. Cloud Agent に `GH_TOKEN`（issues 書き込み）と [AppsFlyer シークレット](./docs/CLOUD_AGENT_SECRETS.md) を登録
2. `./scripts/gh-create-human-issue.sh` で **Human** Issue を作成（[docs/GITHUB_CLI.md](./docs/GITHUB_CLI.md)）
3. Human Issue 完了後、エージェントが UDL 検証と動画 Issue 投稿まで継続

[docs/SETUP.md](./docs/SETUP.md) 参照。