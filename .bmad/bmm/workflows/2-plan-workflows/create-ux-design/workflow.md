     1→# Create UX Design Workflow
     2→
     3→**Goal:** Create comprehensive UX design specifications through collaborative visual exploration and informed decision-making where you act as a UX facilitator working with a product stakeholder.
     4→
     5→---
     6→
     7→## WORKFLOW ARCHITECTURE
     8→
     9→This uses **micro-file architecture** for disciplined execution:
    10→
    11→- Each step is a self-contained file with embedded rules
    12→- Sequential progression with user control at each step
    13→- Document state tracked in frontmatter
    14→- Append-only document building through conversation
    15→
    16→---
    17→
    18→## INITIALIZATION
    19→
    20→### Configuration Loading
    21→
    22→Load config from `{project-root}/.bmad/bmm/config.yaml` and resolve:
    23→
    24→- `project_name`, `output_folder`, `user_name`
    25→- `communication_language`, `document_output_language`, `user_skill_level`
    26→- `date` as system-generated current datetime
    27→
    28→### Paths
    29→
    30→- `installed_path` = `{project-root}/.bmad/bmm/workflows/2-plan-workflows/create-ux-design`
    31→- `template_path` = `{installed_path}/ux-design-template.md`
    32→- `default_output_file` = `{output_folder}/ux-design-specification.md`
    33→
    34→### Output Files
    35→
    36→- Color themes: `{output_folder}/ux-color-themes.html`
    37→- Design directions: `{output_folder}/ux-design-directions.html`
    38→
    39→### Input Document Discovery
    40→
    41→Discover context documents for UX context (Priority: Analysis folder first, then main folder, then sharded):
    42→
    43→- PRD: `{output_folder}/analysis/*prd*.md` or `{output_folder}/*prd*.md` or `{output_folder}/*prd*/**/*.md`
    44→- Product brief: `{output_folder}/analysis/*brief*.md` or `{output_folder}/*brief*.md` or `{output_folder}/*brief*/**/*.md`
    45→- Epics: `{output_folder}/analysis/*epic*.md` or `{output_folder}/*epic*.md` or `{output_folder}/*epic*/**/*.md`
    46→- Research: `{output_folder}/analysis/research/*research*.md` or `{output_folder}/*research*.md` or `{output_folder}/*research*/**/*.md`
    47→- Brainstorming: `{output_folder}/analysis/brainstorming/*brainstorming*.md` or `{output_folder}/*brainstorming*.md`
    48→
    49→---
    50→
    51→## EXECUTION
    52→
    53→Load and execute `steps/step-01-init.md` to begin the UX design workflow.
    54→