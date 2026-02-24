---
name: /git-branch-commit
id: git-branch-commit
category: Git
description: Create or switch to a safe feature branch, stage only intended files, and commit with a clear message.
---
**Goal**
Create a safe working branch and commit only intended changes.

**Workflow**
1. Inspect state.
- Run `git status --short --branch`.
- Check current branch.
- Detect default branch from `origin/HEAD`.
- Confirm whether unrelated local changes exist.

2. Branch handling.
- If on default branch, create `codex/<change-summary>`.
- If already on a feature branch, continue unless user asks otherwise.
- If the user specifies a branch name, use it as-is when valid.

3. Stage carefully.
- Stage explicit target files.
- Review staged diff with `git diff --cached`.
- If required, split into multiple commits by logical unit.

4. Commit.
- Write a concise commit title describing user-visible change.
- Add body only when rationale is needed.
- Prefer commit messages that describe intent, not only file operations.

5. Return outcome.
- Report branch name, commit SHA, and committed files.
- Provide exact push command when push is not yet done.

**Constraints**
- Never include unrelated changes.
- If unexpected modifications are present, stop and ask user how to proceed.
- Never rewrite history unless the user explicitly requests it.
