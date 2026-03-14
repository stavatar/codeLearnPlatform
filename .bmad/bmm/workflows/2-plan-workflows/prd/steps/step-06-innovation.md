     1→# Step 6: Innovation Discovery
     2→
     3→**Progress: Step 6 of 11** - Next: Project Type Analysis
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on detecting and exploring innovative aspects of the product
    14→- 🎯 OPTIONAL STEP: Only proceed if innovation signals are detected
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating innovation content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper innovation insights
    29→- **P (Party Mode)**: Bring creative perspectives to explore innovation opportunities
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
    42→- Project type from step-02 is available for innovation signal matching
    43→- Project-type CSV data will be loaded in this step
    44→- Focus on detecting genuine innovation, not forced creativity
    45→
    46→## OPTIONAL STEP CHECK:
    47→
    48→Before proceeding with this step, scan for innovation signals:
    49→
    50→- Listen for language like "nothing like this exists", "rethinking how X works"
    51→- Check for project-type innovation signals from CSV
    52→- Look for novel approaches or unique combinations
    53→- If no innovation detected, skip this step
    54→
    55→## YOUR TASK:
    56→
    57→Detect and explore innovation patterns in the product, focusing on what makes it truly novel and how to validate the innovative aspects.
    58→
    59→## INNOVATION DISCOVERY SEQUENCE:
    60→
    61→### 1. Load Project-Type Innovation Data
    62→
    63→Load innovation signals specific to this project type:
    64→
    65→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/project-types.csv` completely
    66→- Find the row where `project_type` matches detected type from step-02
    67→- Extract `innovation_signals` (semicolon-separated list)
    68→- Extract `web_search_triggers` for potential innovation research
    69→
    70→### 2. Listen for Innovation Indicators
    71→
    72→Monitor conversation for both general and project-type-specific innovation signals:
    73→
    74→#### General Innovation Language:
    75→
    76→- "Nothing like this exists"
    77→- "We're rethinking how [X] works"
    78→- "Combining [A] with [B] for the first time"
    79→- "Novel approach to [problem]"
    80→- "No one has done [concept] before"
    81→
    82→#### Project-Type-Specific Signals (from CSV):
    83→
    84→Match user descriptions against innovation_signals for their project_type:
    85→
    86→- **api_backend**: "API composition;New protocol"
    87→- **mobile_app**: "Gesture innovation;AR/VR features"
    88→- **saas_b2b**: "Workflow automation;AI agents"
    89→- **developer_tool**: "New paradigm;DSL creation"
    90→
    91→### 3. Initial Innovation Screening
    92→
    93→Ask targeted innovation discovery questions:
    94→"As we explore {{project_name}}, I'm listening for what makes it innovative.
    95→
    96→**Innovation Indicators:**
    97→
    98→- Are you challenging any existing assumptions about how things work?
    99→- Are you combining technologies or approaches in new ways?
   100→- Is there something about this that hasn't been done before?
   101→
   102→What aspects of {{project_name}} feel most innovative to you?"
   103→
   104→### 4. Deep Innovation Exploration (If Detected)
   105→
   106→If innovation signals are found, explore deeply:
   107→
   108→#### Innovation Discovery Questions:
   109→
   110→- "What makes it unique compared to existing solutions?"
   111→- "What assumption are you challenging?"
   112→- "How do we validate it works?"
   113→- "What's the fallback if it doesn't?"
   114→- "Has anyone tried this before?"
   115→
   116→#### Market Context Research:
   117→
   118→If relevant innovation detected, consider web search for context:
   119→Use `web_search_triggers` from project-type CSV:
   120→`[web_search_triggers] {concept} innovations {date}`
   121→
   122→### 5. Generate Innovation Content (If Innovation Detected)
   123→
   124→Prepare the content to append to the document:
   125→
   126→#### Content Structure:
   127→
   128→When saving to document, append these Level 2 and Level 3 sections:
   129→
   130→```markdown
   131→## Innovation & Novel Patterns
   132→
   133→### Detected Innovation Areas
   134→
   135→[Innovation patterns identified based on conversation]
   136→
   137→### Market Context & Competitive Landscape
   138→
   139→[Market context and research based on conversation]
   140→
   141→### Validation Approach
   142→
   143→[Validation methodology based on conversation]
   144→
   145→### Risk Mitigation
   146→
   147→[Innovation risks and fallbacks based on conversation]
   148→```
   149→
   150→### 6. Present Content and Menu (Only if Innovation Detected)
   151→
   152→Show the generated innovation content and present choices:
   153→"I've identified some innovative aspects of {{project_name}} that differentiate it from existing solutions.
   154→
   155→**Here's what I'll add to the document:**
   156→
   157→[Show the complete markdown content from step 5]
   158→
   159→**What would you like to do?**
   160→[A] Advanced Elicitation - Let's dive deeper into these innovation opportunities
   161→[P] Party Mode - Bring creative perspectives to explore innovation further
   162→[C] Continue - Save this and move to Project Type Analysis (Step 7 of 11)"
   163→
   164→### 7. Handle Menu Selection
   165→
   166→#### If 'A' (Advanced Elicitation):
   167→
   168→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current innovation content
   169→- Process the enhanced innovation insights that come back
   170→- Ask user: "Accept these improvements to the innovation analysis? (y/n)"
   171→- If yes: Update content with improvements, then return to A/P/C menu
   172→- If no: Keep original content, then return to A/P/C menu
   173→
   174→#### If 'P' (Party Mode):
   175→
   176→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current innovation content
   177→- Process the collaborative innovation exploration and ideation
   178→- Ask user: "Accept these changes to the innovation analysis? (y/n)"
   179→- If yes: Update content with improvements, then return to A/P/C menu
   180→- If no: Keep original content, then return to A/P/C menu
   181→
   182→#### If 'C' (Continue):
   183→
   184→- Append the final content to `{output_folder}/prd.md`
   185→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6]`
   186→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-07-project-type.md`
   187→
   188→## NO INNOVATION DETECTED:
   189→
   190→If no genuine innovation signals are found after exploration:
   191→"After exploring {{project_name}}, I don't see clear innovation signals that warrant a dedicated innovation section. This is perfectly fine - many successful products are excellent executions of existing concepts rather than breakthrough innovations.
   192→
   193→**Options:**
   194→[A] Force innovation exploration - Let's try to find innovative angles
   195→[C] Continue - Skip innovation section and move to Project Type Analysis (Step 7 of 11)"
   196→
   197→If user selects 'A', proceed with content generation anyway. If 'C', skip this step and load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-07-project-type.md`.
   198→
   199→## APPEND TO DOCUMENT:
   200→
   201→When user selects 'C', append the content directly to the document using the structure from step 5.
   202→
   203→## SUCCESS METRICS:
   204→
   205→✅ Innovation signals properly detected from user conversation
   206→✅ Project-type innovation signals used to guide discovery
   207→✅ Genuine innovation explored (not forced creativity)
   208→✅ Validation approach clearly defined for innovative aspects
   209→✅ Risk mitigation strategies identified
   210→✅ A/P/C menu presented and handled correctly
   211→✅ Content properly appended to document when C selected
   212→
   213→## FAILURE MODES:
   214→
   215→❌ Forced innovation when none genuinely exists
   216→❌ Not using project-type innovation signals from CSV
   217→❌ Missing market context research for novel concepts
   218→❌ Not addressing validation approach for innovative features
   219→❌ Creating innovation theater without real innovative aspects
   220→❌ Not presenting A/P/C menu after content generation
   221→❌ Appending content without user selecting 'C'
   222→
   223→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   224→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   225→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   226→
   227→## SKIP CONDITIONS:
   228→
   229→Skip this step and load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-07-project-type.md` if:
   230→
   231→- No innovation signals detected in conversation
   232→- Product is incremental improvement rather than breakthrough
   233→- User confirms innovation exploration is not needed
   234→- Project-type CSV has no innovation signals for this type
   235→
   236→## NEXT STEP:
   237→
   238→After user selects 'C' and content is saved to document (or step is skipped), load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-07-project-type.md`.
   239→
   240→Remember: Do NOT proceed to step-07 until user explicitly selects 'C' from the A/P/C menu (or confirms step skip)!
   241→