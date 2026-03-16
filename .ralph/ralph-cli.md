# CLI / Session Workflow Rules

## cli: commit immediately after green tests [all tasks] [freq:10] [stage:execute] ANCHOR
VIOLATION: Tasks 1-8 all experienced session interruption between green tests and commit. Chain: `bash test.sh && git add files && git commit -m "msg"`. Never separate into individual tool calls. Commit is the only durable output.

## cli: skip reads for pre-existing deliverables [all tasks] [freq:8] [stage:execute]
VIOLATION: 3-5 sessions wasted per task reading files before implementation. When state is known, go straight to: mkdir → Write → test && commit.

## cli: parallel Write for independent files [config files] [freq:2] [stage:execute]
Create independent files in single parallel batch (e.g., ci.yml + robots.txt, or package.json + .gitignore + .env.example).

## cli: check git log for task marker before re-creating [sprint-tasks.md] [freq:3] [stage:execute]
`git log --grep='task:ID'` — if commit exists, exit immediately. No verification needed for completed tasks.
