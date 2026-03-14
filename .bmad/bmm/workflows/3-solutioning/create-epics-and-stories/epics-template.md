     1→# {{project_name}} - Epic Breakdown
     2→
     3→**Author:** {{user_name}}
     4→**Date:** {{date}}
     5→**Project Level:** {{project_level}}
     6→**Target Scale:** {{target_scale}}
     7→
     8→---
     9→
    10→## Overview
    11→
    12→This document provides the complete epic and story breakdown for {{project_name}}, decomposing the requirements from the [PRD](./PRD.md) into implementable stories.
    13→
    14→**Living Document Notice:** This is the initial version. It will be updated after UX Design and Architecture workflows add interaction and technical details to stories.
    15→
    16→{{epics_summary}}
    17→
    18→---
    19→
    20→## Functional Requirements Inventory
    21→
    22→{{fr_inventory}}
    23→
    24→---
    25→
    26→## FR Coverage Map
    27→
    28→{{fr_coverage_map}}
    29→
    30→---
    31→
    32→<!-- Repeat for each epic (N = 1, 2, 3...) -->
    33→
    34→## Epic {{N}}: {{epic_title_N}}
    35→
    36→{{epic_goal_N}}
    37→
    38→<!-- Repeat for each story (M = 1, 2, 3...) within epic N -->
    39→
    40→### Story {{N}}.{{M}}: {{story_title_N_M}}
    41→
    42→As a {{user_type}},
    43→I want {{capability}},
    44→So that {{value_benefit}}.
    45→
    46→**Acceptance Criteria:**
    47→
    48→**Given** {{precondition}}
    49→**When** {{action}}
    50→**Then** {{expected_outcome}}
    51→
    52→**And** {{additional_criteria}}
    53→
    54→**Prerequisites:** {{dependencies_on_previous_stories}}
    55→
    56→**Technical Notes:** {{implementation_guidance}}
    57→
    58→<!-- End story repeat -->
    59→
    60→---
    61→
    62→<!-- End epic repeat -->
    63→
    64→---
    65→
    66→## FR Coverage Matrix
    67→
    68→{{fr_coverage_matrix}}
    69→
    70→---
    71→
    72→## Summary
    73→
    74→{{epic_breakdown_summary}}
    75→
    76→---
    77→
    78→_For implementation: Use the `create-story` workflow to generate individual story implementation plans from this epic breakdown._
    79→
    80→_This document will be updated after UX Design and Architecture workflows to incorporate interaction details and technical decisions._
    81→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
