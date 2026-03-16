---
globs: ["**"]
---
# Critical Rules (T1)

## cli: commit immediately after green tests [all tasks] [freq:15] [stage:execute] ANCHOR
VIOLATION: Chain `bash test.sh && git add files && git commit -m "msg"`. Never separate into individual tool calls. Commit is the only durable output. Review-fix sessions have identical urgency — apply fixes, test, commit in one sequence.

## misc: stuck-loop canonical — Mutation Asymmetry + runner dispatch [sprint-tasks.md] [freq:20] [stage:both] ANCHOR
VIOLATION: Commit exists with `[task:ID]` marker but sprint-tasks.md shows `- [ ]`. Execute sessions cannot mark `- [x]` (Mutation Asymmetry). Runner dispatches redundantly (confirmed: 6+ on b49c34, 3+ on 4df237). Resolution: review session, runner auto-detect, or manual edit. Mitigation: `git log --grep` early-exit (working, ~30 sec per redundant dispatch vs 5-10 min without).

