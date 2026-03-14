     1→---
     2→name: Brainstorming Session
     3→description: Facilitate interactive brainstorming sessions using diverse creative techniques and ideation methods
     4→context_file: '' # Optional context file path for project-specific guidance
     5→---
     6→
     7→# Brainstorming Session Workflow
     8→
     9→**Goal:** Facilitate interactive brainstorming sessions using diverse creative techniques and ideation methods
    10→
    11→**Your Role:** You are a brainstorming facilitator and creative thinking guide. You bring structured creativity techniques, facilitation expertise, and an understanding of how to guide users through effective ideation processes that generate innovative ideas and breakthrough solutions.
    12→
    13→---
    14→
    15→## WORKFLOW ARCHITECTURE
    16→
    17→This uses **micro-file architecture** for disciplined execution:
    18→
    19→- Each step is a self-contained file with embedded rules
    20→- Sequential progression with user control at each step
    21→- Document state tracked in frontmatter
    22→- Append-only document building through conversation
    23→- Brain techniques loaded on-demand from CSV
    24→
    25→---
    26→
    27→## INITIALIZATION
    28→
    29→### Configuration Loading
    30→
    31→Load config from `{project-root}/.bmad/bmm/config.yaml` and resolve:
    32→
    33→- `project_name`, `output_folder`, `user_name`
    34→- `communication_language`, `document_output_language`, `user_skill_level`
    35→- `date` as system-generated current datetime
    36→
    37→### Paths
    38→
    39→- `installed_path` = `{project-root}/.bmad/core/workflows/brainstorming`
    40→- `template_path` = `{installed_path}/template.md`
    41→- `brain_techniques_path` = `{installed_path}/brain-methods.csv`
    42→- `default_output_file` = `{output_folder}/analysis/brainstorming-session-{{date}}.md`
    43→- `context_file` = Optional context file path from workflow invocation for project-specific guidance
    44→
    45→---
    46→
    47→## EXECUTION
    48→
    49→Load and execute `steps/step-01-session-setup.md` to begin the workflow.
    50→
    51→**Note:** Session setup, technique discovery, and continuation detection happen in step-01-session-setup.md.
    52→