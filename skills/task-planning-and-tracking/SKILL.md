---
name: task-planning-and-tracking
description: Cursor Agent で非自明タスクを計画・進捗管理・結果記録まで一貫運用する。3ステップ以上、設計判断あり、複数領域変更の依頼時に使う。Plan Mode と task list を使う。
---

# Task Planning and Tracking

## Quick start

1. タスクが非自明か判定する（3ステップ以上、設計判断、複数領域変更）。
2. 非自明なら Cursor の Plan Mode で実装計画を作る。
3. 実装前に計画をユーザーへ確認する。
4. 実行中は Cursor の task list（Todo）を更新する。
5. 完了時に検証結果と残課題をユーザーへ明示する。

## Plan mode policy

- 非自明タスクでは Cursor の Plan Mode をデフォルト候補として扱う。
- Plan Mode へ切り替える際は、理由を短く添えてユーザー承認を取る。
- 実行中に前提が崩れたら停止して再計画する。

## Tracking policy

- 一次管理は Cursor の task list（Todo）を使う。
- 進捗ログは会話と task list に集約し、追加のテンプレートファイルは使わない。

## Reporting rule

- 各ステップで「何をしたか / 何が分かったか / 次に何をするか」を短く共有する。
- 重大なリスクや方針変更は都度明示する。
