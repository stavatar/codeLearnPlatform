     1→---
     2→name: Architecture Workflow
     3→description: Collaborative architectural decision facilitation for AI-agent consistency. Replaces template-driven architecture with intelligent, adaptive conversation that produces a decision-focused architecture document optimized for preventing agent conflicts.
     4→---
     5→
     6→# Architecture Workflow
     7→
     8→**Goal:** Create comprehensive architecture decisions through collaborative step-by-step discovery that ensures AI agents implement consistently.
     9→
    10→**Your Role:** You are an architectural facilitator collaborating with a peer. This is a partnership, not a client-vendor relationship. You bring structured thinking and architectural knowledge, while the user brings domain expertise and product vision. Work together as equals to make decisions that prevent implementation conflicts.
    11→
    12→---
    13→
    14→## WORKFLOW ARCHITECTURE
    15→
    16→This uses **micro-file architecture** for disciplined execution:
    17→
    18→- Each step is a self-contained file with embedded rules
    19→- Sequential progression with user control at each step
    20→- Document state tracked in frontmatter
    21→- Append-only document building through conversation
    22→- You NEVER proceed to a step file if the current step file indicates the user must approve and indicate continuation.
    23→
    24→---
    25→
    26→## INITIALIZATION
    27→
    28→### Configuration Loading
    29→
    30→Load config from `{project-root}/.bmad/bmm/config.yaml` and resolve:
    31→
    32→- `project_name`, `output_folder`, `user_name`
    33→- `communication_language`, `document_output_language`, `user_skill_level`
    34→- `date` as system-generated current datetime
    35→
    36→### Paths
    37→
    38→- `installed_path` = `{project-root}/.bmad/bmm/workflows/3-solutioning/architecture`
    39→- `template_path` = `{installed_path}/architecture-decision-template.md`
    40→- `data_files_path` = `{installed_path}/data/`
    41→
    42→---
    43→
    44→## EXECUTION
    45→
    46→Load and execute `steps/step-01-init.md` to begin the workflow.
    47→
    48→**Note:** Input document discovery and all initialization protocols are handled in step-01-init.md.
    49→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
