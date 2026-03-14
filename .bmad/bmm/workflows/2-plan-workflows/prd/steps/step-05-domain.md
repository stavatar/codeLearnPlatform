     1→# Step 5: Domain-Specific Exploration
     2→
     3→**Progress: Step 5 of 11** - Next: Innovation Focus
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on domain-specific requirements and compliance needs
    14→- 🎯 OPTIONAL STEP: Only proceed if complexity_level = "high" from step-02
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating domain content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper domain insights
    29→- **P (Party Mode)**: Bring domain expertise perspectives to explore requirements
    30→- **C (Continue)**: Save the content to the document and proceed to next step
    31→
    32→## PROTOCOL INTEGRATION:
    33→
    34→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    35→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    36→- PROTOCOLS always return to this step's A/P/C menu
    37→- User accepts/rejects protocol changes before proceeding
    38→
    39→## CONTEXT BOUNDARIES:
    40→
    41→- Current document and frontmatter from previous steps are available
    42→- Domain complexity from step-02 should be "high" to justify this step
    43→- Domain-specific CSV data will be loaded in this step
    44→- Focus on compliance, regulations, and domain-specific constraints
    45→
    46→## OPTIONAL STEP CHECK:
    47→
    48→Before proceeding with this step, verify:
    49→
    50→- Is `complexity_level` from step-02 equal to "high" and/or does the domain have specific regulatory/compliance needs?
    51→- Would domain exploration significantly impact the product requirements?
    52→
    53→If NO to these questions, skip this step and load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-06-innovation.md`.
    54→
    55→## YOUR TASK:
    56→
    57→Explore domain-specific requirements for complex domains that need specialized compliance, regulatory, or industry-specific considerations.
    58→
    59→## DOMAIN EXPLORATION SEQUENCE:
    60→
    61→### 1. Load Domain Configuration Data
    62→
    63→Load domain-specific configuration for complex domains:
    64→
    65→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/domain-complexity.csv` completely
    66→- Find the row where `domain` matches the detected domain from step-02
    67→- Extract these columns:
    68→  - `key_concerns` (semicolon-separated list)
    69→  - `required_knowledge` (domain expertise needed)
    70→  - `web_searches` (suggested research queries)
    71→  - `special_sections` (domain-specific sections to document)
    72→
    73→### 2. Present Domain Complexity Context
    74→
    75→Start by explaining why this step is needed:
    76→"Since {{project_name}} is in the {domain} domain with high complexity, we need to explore domain-specific requirements.
    77→
    78→**Key Concerns for {domain}:**
    79→[List the key_concerns from CSV]
    80→
    81→This step will help us understand regulatory requirements, compliance needs, and industry-specific constraints that will shape our product."
    82→
    83→### 3. Explore Domain-Specific Requirements
    84→
    85→For each concern in `key_concerns` from the CSV:
    86→
    87→#### Domain Concern Exploration:
    88→
    89→- Ask the user about their approach to this concern
    90→- Discuss implications for the product design and requirements
    91→- Document specific requirements, constraints, and compliance needs
    92→
    93→**Example for Healthcare Domain:**
    94→If key_concerns = "FDA approval;Clinical validation;HIPAA compliance;Patient safety;Medical device classification;Liability"
    95→
    96→Ask about each:
    97→
    98→- "Will this product require FDA approval? What classification?"
    99→- "How will you validate clinical accuracy and safety?"
   100→- "What HIPAA compliance measures are needed?"
   101→- "What patient safety protocols must be in place?"
   102→- "What liability considerations affect the design?"
   103→
   104→### 4. Synthesize Domain Requirements
   105→
   106→Based on the conversation, synthesize domain requirements that will shape everything:
   107→
   108→#### Categories to Document:
   109→
   110→- **Regulatory requirements** (from key_concerns)
   111→- **Compliance needs** (from key_concerns)
   112→- **Industry standards** (from required_knowledge)
   113→- **Safety/risk factors** (from key_concerns)
   114→- **Required validations** (from key_concerns)
   115→- **Special expertise needed** (from required_knowledge)
   116→
   117→Explain how these inform:
   118→
   119→- What features are mandatory
   120→- What NFRs are critical
   121→- How to sequence development
   122→- What validation is required
   123→
   124→### 5. Generate Domain-Specific Content
   125→
   126→Prepare the content to append to the document:
   127→
   128→#### Content Structure:
   129→
   130→When saving to document, append these Level 2 and Level 3 sections:
   131→
   132→```markdown
   133→## Domain-Specific Requirements
   134→
   135→### [Domain Name] Compliance & Regulatory Overview
   136→
   137→[Domain context summary based on conversation]
   138→
   139→### Key Domain Concerns
   140→
   141→[Key concerns addressed based on conversation]
   142→
   143→### Compliance Requirements
   144→
   145→[Compliance requirements based on conversation]
   146→
   147→### Industry Standards & Best Practices
   148→
   149→[Industry standards based on conversation]
   150→
   151→### Required Expertise & Validation
   152→
   153→[Required knowledge and validation based on conversation]
   154→
   155→### Implementation Considerations
   156→
   157→[Implementation implications based on conversation]
   158→```
   159→
   160→### 6. Handle Special Sections
   161→
   162→Parse `special_sections` list from the matched CSV row. For each section name, generate corresponding subsections:
   163→
   164→**Example mappings from CSV:**
   165→
   166→- "clinical_requirements" → Add clinical validation requirements
   167→- "regulatory_pathway" → Document approval pathway timeline
   168→- "safety_measures" → Specify safety protocols and monitoring
   169→- "compliance_matrix" → Create compliance tracking matrix
   170→
   171→### 7. Present Content and Menu
   172→
   173→Show the generated domain content and present choices:
   174→"I've documented the {domain}-specific requirements that will shape {{project_name}}. These constraints are critical for success in this complex domain.
   175→
   176→**Here's what I'll add to the document:**
   177→
   178→[Show the complete markdown content from step 6]
   179→
   180→**What would you like to do?**
   181→[A] Advanced Elicitation - Let's dive deeper into these domain requirements
   182→[P] Party Mode - Bring domain expertise perspectives to validate requirements
   183→[C] Continue - Save this and move to Innovation Focus (Step 6 of 11)"
   184→
   185→### 8. Handle Menu Selection
   186→
   187→#### If 'A' (Advanced Elicitation):
   188→
   189→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current domain content
   190→- Process the enhanced domain insights that come back
   191→- Ask user: "Accept these domain requirement improvements? (y/n)"
   192→- If yes: Update content with improvements, then return to A/P/C menu
   193→- If no: Keep original content, then return to A/P/C menu
   194→
   195→#### If 'P' (Party Mode):
   196→
   197→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current domain requirements
   198→- Process the collaborative domain expertise and validation
   199→- Ask user: "Accept these changes to domain requirements? (y/n)"
   200→- If yes: Update content with improvements, then return to A/P/C menu
   201→- If no: Keep original content, then return to A/P/C menu
   202→
   203→#### If 'C' (Continue):
   204→
   205→- Append the content to `{output_folder}/prd.md`
   206→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5]`
   207→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-06-innovation.md`
   208→
   209→## APPEND TO DOCUMENT:
   210→
   211→When user selects 'C', append the content directly to the document using the structure from step 6.
   212→
   213→## SUCCESS METRICS:
   214→
   215→✅ Domain complexity properly validated as high before proceeding
   216→✅ All key concerns from CSV explored with user input
   217→✅ Compliance requirements clearly documented
   218→✅ Domain expertise needs identified and documented
   219→✅ Special sections generated per CSV configuration
   220→✅ A/P/C menu presented and handled correctly
   221→✅ Content properly appended to document when C selected
   222→
   223→## FAILURE MODES:
   224→
   225→❌ Proceeding with domain exploration when complexity is not high
   226→❌ Not loading or using CSV domain configuration properly
   227→❌ Missing critical domain concerns from the key_concerns list
   228→❌ Not connecting domain requirements to product implications
   229→❌ Generating generic content without domain-specific details
   230→❌ Not presenting A/P/C menu after content generation
   231→❌ Appending content without user selecting 'C'
   232→
   233→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   234→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   235→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   236→
   237→## SKIP CONDITIONS:
   238→
   239→Skip this step and load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-06-innovation.md` if:
   240→
   241→- `complexity_level` from step-02 is not "high"
   242→- Domain has no specific regulatory/compliance requirements
   243→- User confirms domain exploration is not needed
   244→
   245→## NEXT STEP:
   246→
   247→After user selects 'C' and content is saved to document, load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-06-innovation.md`.
   248→
   249→Remember: Do NOT proceed to step-06 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   250→