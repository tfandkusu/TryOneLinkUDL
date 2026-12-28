<!-- gh issue create --body-file 用。scripts/gh-create-platform-issue.sh から参照 -->

# Human: 検証用 Cloud Agent OS の選択

**ラベル:** `Human`

## 背景

- iOS のビルド・シミュレータ録画は **macOS** クラウド VM が必要です。
- Android **エミュレータ**の録画は **Ubuntu（KVM）** が向きやすく、macOS VM では HVF 制約で起動できません（[PROGRESS.md](./PROGRESS.md)）。

[goal.md](../goal.md) では、**macOS / Ubuntu のどちらで Cloud Agent を動かすか**を人間に選んでもらってよいとしています。

## お願い

次の UDL 検証・動画撮影を、どの環境で進めるか教えてください。

| 選択肢 | 用途 |
|--------|------|
| **macOS** | iOS シナリオ 1–3 の録画、Android は `assembleDebug` / ユニットテストのみ |
| **Ubuntu（KVM / nested 仮想化）** | Android シナリオ 1–3 のエミュレータ録画（KVM なしの Ubuntu VM ではエミュレータ不可） |
| **実機 Android + adb** | macOS 環境のまま USB 接続実機で録画（エミュレータ不要） |
| **両方** | iOS は macOS、Android は Ubuntu で別 Issue / 別実行に分割 |

Issue コメントで上記のいずれか（と、Android を実機で撮る場合はその旨）を返信してください。