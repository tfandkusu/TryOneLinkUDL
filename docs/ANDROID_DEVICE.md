# Android 検証環境（エミュレータ / 実機）

## 制約

| 環境 | エミュレータ |
|------|----------------|
| Cloud Agent **macOS** | HVF 不可（起動失敗） |
| Cloud Agent **Ubuntu（通常）** | `/dev/kvm` なしの VM では不可（2025-12 調査） |
| **nested 仮想化付き Ubuntu** または **ローカル / CI 実機** | 可能 |

## 実機で録画（推奨）

```bash
adb devices   # 1 台以上 connected
REQUIRE_KVM=0 ./scripts/record-android-scenario2-3.sh
```

macOS クラウド VM でも **adb 接続の実機** があれば上記でシナリオ 2・3 を録画できます（Human テンプレート: `human_android_device.yml`）。

## nested KVM（Cloud Agent・確定方針）

Android エミュレータ録画は **Ubuntu + `virtualization: nested`** の別 Environment で行います。手順は [KVM_UBUNTU_CLOUD_AGENT.md](./KVM_UBUNTU_CLOUD_AGENT.md)。

```bash
./scripts/verify-kvm-android-env.sh
REQUIRE_KVM=1 ./scripts/record-android-scenario2-3.sh
```

## その他

1. **実機**: USB / ワイヤレス adb で `record-android-scenario2-3.sh`（`REQUIRE_KVM=0`）
2. **Emulator**: KVM 付きマシンで同スクリプト
3. 方針不明なときは [Human Issue（macOS / Ubuntu）](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml)

## ビルドのみ（macOS / CI）

```bash
cd android && ./gradlew assembleDebug test
```

録画は別環境で行う。