---
name: /create-pr
id: create-pr
category: GitHub
description: Create a reviewer-ready pull request from current branch to default branch.
---
Use `$create-pr` skill to create a pull request.

**Steps**
1. Detect default branch from `origin/HEAD` and identify current branch.
2. Diff current branch against default branch.
3. Read `CLAUDE.md`, `.github/PULL_REQUEST_TEMPLATE.md`, and related plan/proposal/Issue context when present.
4. Draft evidence-based PR title/body with rationale, scope, impact, risk, and validation summary.
5. Create PR with `gh pr create --base <default-branch> --head <current-branch>` and apply template sections.
6. Return PR URL/title; if blocked, report exact cause and next command.

**Constraints**
- Do not invent Issue links, plan files, or test results.
- Keep statements evidence-based and reviewer-oriented.
- If commits or push are missing, stop and provide exact next commands.
