---
name: verification-and-elegance-gate
description: 完了宣言前に動作証明と品質確認を行う。テスト・ログ・差分検証の提示が必要なタスクや、非自明な設計判断を含む変更で使う。
---

# Verification and Elegance Gate

## 完了前チェック

- 実装だけで完了扱いにしない。必ず動作証明を付ける。
- 変更に応じた検証手段（テスト、実操作、ログ確認）を選ぶ。
- 必要なら `main` と挙動差分を比較して回帰がないことを示す。

## Verification checklist

- [ ] 対象機能の確認手順を実行した
- [ ] テスト結果を確認した（成功/失敗と理由）
- [ ] エラー/警告ログを確認した
- [ ] 変更の意図と結果が一致している
- [ ] 残リスクがあれば明示した

## Elegance pause (非自明タスクのみ)

1. この修正は過剰に複雑ではないか？
2. いま得た知見でより簡潔に書けないか？
3. 可読性/保守性/拡張性のバランスは適切か？

単純な修正ではこの見直しを短く済ませ、過剰設計を避ける。

## Reporting template

```markdown
## Verification
- Steps:
- Test results:
- Logs:
- Behavior diff (if applicable):

## Quality check
- Elegance decision:
- Residual risks:
```
