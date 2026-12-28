# Android 録画用: Ubuntu + nested KVM Cloud Environment

## 方針（確定）

- **iOS** 検証・録画: 既存の **macOS** Environment（`tfandkusu/TryOneLinkUDL`）
- **Android** エミュレータ録画: **`virtualization: nested`** の **Ubuntu** Environment（`/dev/kvm` 必須）

macOS 1 環境に Ubuntu を混在できないため、Android 用は **別名の Environment をダッシュボードで複製**してから nested 設定を Save してください。

## ダッシュボード手順

1. [Cloud Agents → Environments](https://cursor.com/dashboard/cloud-agents/environments) を開く
2. **TryOneLinkUDL（macOS）** はそのまま維持
3. **Add environment**（または複製）で同リポジトリ用に **Ubuntu** 環境を追加（例: `TryOneLinkUDL-android-kvm`）
4. 提案済みの `environment.json` を貼り付けて **Save**（またはドラフトビルドを **Activate**）
5. 必須項目:
   - `"platform": "ubuntu"`
   - `"virtualization": "nested"`
   - `install` → `cd /agent/repos/TryOneLinkUDL && bash scripts/cloud-env-install-android.sh`
   - `start` → `cd /agent/repos/TryOneLinkUDL && bash scripts/cloud-env-start-android-emulator.sh`

リポジトリ同梱の雛形: [`.cursor/environment-android-kvm.json`](../.cursor/environment-android-kvm.json)

## エージェント上での検証

```bash
./scripts/verify-kvm-android-env.sh
REQUIRE_KVM=1 ./scripts/record-android-scenario2-3.sh
GH_TOKEN=… ./scripts/gh-create-verification-android-issue.sh \
  --attach /opt/cursor/artifacts/android-scenario2-custom-scheme-XYZ789.mp4 \
  --attach /opt/cursor/artifacts/android-scenario3-launcher-no-code.mp4
```

## 注意

- nested なし Ubuntu では `/dev/kvm` がなく、録画スクリプトは即終了します（[ANDROID_DEVICE.md](./ANDROID_DEVICE.md)）
- `APPSFLYER_DEV_KEY_ANDROID`（および iOS 用は `APPSFLYER_DEV_KEY_IOS`）は環境変数で注入し、コミットしません
- Issue 作成には `GH_TOKEN`（issues 書き込み）が必要です（[GITHUB_CLI.md](./GITHUB_CLI.md)）