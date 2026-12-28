# Android 検証環境（エミュレータ / 実機）

## 制約

| 環境 | エミュレータ |
|------|----------------|
| Cloud Agent **macOS** | HVF 不可（起動失敗） |
| Cloud Agent **Ubuntu（通常）** | `/dev/kvm` なしの VM では不可（2025-12 調査） |
| **nested 仮想化付き Ubuntu** または **ローカル / CI 実機** | 可能 |

## 推奨

1. **実機**: USB / ワイヤレス adb で `record-android-scenario2-3.sh`（エミュレータ不要）
2. **Emulator**: KVM 付きマシンで同スクリプト
3. 方針不明なときは [Human Issue（macOS / Ubuntu）](https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml)

## ビルドのみ（macOS / CI）

```bash
cd android && ./gradlew assembleDebug test
```

録画は別環境で行う。