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
| `docs/ANDROID_DEVICE.md` | Android 実機 / KVM の選び方 |

## 次のステップ

1. ローカルに [環境変数または gitignore 設定](./docs/LOCAL_ENV.md)（`APPSFLYER_DEV_KEY_IOS` / `APPSFLYER_DEV_KEY_ANDROID` 等）を用意する
2. `./scripts/verify-agent-env.sh` が通ることを確認
3. `./scripts/gh-create-human-issue.sh`（AppsFlyer）と、Android 実機なら `./scripts/gh-create-human-android-device.sh`（[GITHUB_CLI.md](./docs/GITHUB_CLI.md)）
4. 検証完了後 `./scripts/gh-create-verification-ios-issue.sh` と Android 用スクリプトで動画 Issue を作成

[docs/SETUP.md](./docs/SETUP.md) 参照。