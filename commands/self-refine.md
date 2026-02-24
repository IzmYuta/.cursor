---
name: /self-refine
id: self-refine
category: Review
description: Grounded self-review workflow that gathers missing external context before judging code/design quality.
---
Use `$self-refine` skill to run an evidence-based review.

**Steps**
1. Detect required external context.
- Look for GitHub Issue/PR links or numbers.
- Look for Figma links.
- Look for library/framework usage that should be checked against official docs.
- List unknowns that cannot be verified locally.

2. Retrieve context before reviewing.
- GitHub context: use `gh issue view <number>` / `gh pr view <number>` and include key comments/metadata when needed.
- Figma context: use Figma MCP to confirm expected behavior/spec.
- Library usage context: use Context7 (`resolve-library-id` then `query-docs`) for authoritative usage checks.
- Other unknown facts: verify with reliable primary web sources.

3. Review with evidence.
- Base findings on retrieved evidence, not assumptions.
- Distinguish confirmed facts from inference.
- Cite source type for each major finding.

4. Report uncertainty explicitly.
- If required context cannot be retrieved, state what was attempted and what remains unknown.
- Avoid definitive conclusions when critical inputs are missing.

**Output**
1. Context checked
2. Findings (severity order, with evidence)
3. Assumptions and gaps
4. Suggested fixes

**Constraints**
- Do not claim verification without citing retrieved context.
- Do not skip external lookup when the request depends on it.
