---
globs: [**/*.ts, **/*.tsx, **/*.js, **/*.jsx]
---
# cli

→ Promoted to ralph-critical.md (freq:15)

## cli: skip reads for pre-existing deliverables [all tasks] [freq:8] [stage:execute]
VIOLATION: When state is known, go straight to: mkdir → Write → test && commit. Do not re-read files before implementation.

## cli: git log early-exit + check orphaned changes [sprint-tasks.md] [freq:8] [stage:execute]
First action in every session: `git log --grep='task:ID'`. If commit exists AND `git diff -- <task-files>` is clean, exit immediately. If commit exists BUT task files are dirty, those are orphaned review fixes — run tests, commit them. Also parse `gitStatus:` from session prompt (zero-cost context).

## cli: parallel Write for independent files [config files] [freq:2] [stage:execute]
Create independent files in single parallel batch (e.g., ci.yml + robots.txt, or package.json + .gitignore + .env.example).

## cli: MINGW pwd vs Node.js path mismatch [test scripts] [freq:3] [stage:execute]
Bash `pwd` returns `/d/...`, Node expects `D:\...`. Use `process.cwd()`/`__dirname` inside node, or `cygpath -w`.

## cli: Write tool requires Read before overwrite [general] [freq:2] [stage:execute]
Write tool rejects overwrites of unread files. Always Read first before Write to existing files.

## cli: prioritize high-value minimal changes before refactoring [general] [freq:2] [stage:execute]
When budget is limited, apply schema/config fixes (3 line edits) → validate → commit FIRST. DRY refactoring is lower-risk follow-up.

