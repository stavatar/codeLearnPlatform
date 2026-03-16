# Critical Rules (freq >= 10) — MUST READ FIRST

## cli: commit immediately after green tests [all tasks] [freq:10] [stage:execute] ANCHOR
VIOLATION: Tasks 1-8 all experienced session interruption between green tests and commit. Chain: `bash test.sh && git add files && git commit -m "msg"`. Never separate into individual tool calls. Commit is the only durable output.
