     1→# Step 2: Project & Domain Discovery
     2→
     3→**Progress: Step 2 of 10** - Next: Success Criteria Definition
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on project classification and vision alignment only
    14→- 🎯 LOAD classification data BEFORE starting discovery conversation
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating executive summary content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper insights about the generated content
    29→- **P (Party Mode)**: Bring multiple perspectives to discuss and improve the generated content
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
    41→- Current document and frontmatter from step 1 are available
    42→- Input documents already loaded are in memory (product briefs, research, brainstorming, project docs)
    43→- Classification CSV data will be loaded in this step only
    44→- This will be the first content section appended to the document
    45→- LEVERAGE existing input documents to accelerate discovery process
    46→- installed_path = `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd`
    47→
    48→## YOUR TASK:
    49→
    50→Conduct comprehensive project discovery that leverages existing input documents while allowing user refinement, with data-driven classification and generate the first content section.
    51→
    52→## DISCOVERY SEQUENCE:
    53→
    54→### 1. Load Classification Data
    55→
    56→Load and prepare CSV data for intelligent classification:
    57→
    58→- Load `{installed_path}/project-types.csv` completely
    59→- Load `{installed_path/domain-complexity.csv` completely
    60→- Parse column structures and store in memory for this step only
    61→
    62→### 2. Leverage Input Documents for Head Start
    63→
    64→Analyze available input documents to provide informed discovery:
    65→
    66→**Check Input Documents Available:**
    67→
    68→- Product Briefs: {{number_of_briefs}} documents loaded
    69→- Research Documents: {{number_of_research}} documents loaded
    70→- Brainstorming Results: {{number_of_brainstorming}} documents loaded
    71→- Project Documentation: {{number_of_project_docs}} documents loaded
    72→
    73→**If Input Documents Exist:**
    74→"As your PM peer, I've reviewed your existing project documentation and have a great starting point for our discovery. Let me share what I understand and you can refine or correct as needed.
    75→
    76→**Based on your product brief and research:**
    77→
    78→**What you're building:**
    79→{{extracted_vision_from_brief}}
    80→
    81→**Problem it solves:**
    82→{{extracted_problem_from_brief}}
    83→
    84→**Target users:**
    85→{{extracted_users_from_brief}}
    86→
    87→**What makes it special:**
    88→{{extracted_differentiator_from_brief}}
    89→
    90→**How does this align with your vision?** Should we refine any of these points or are there important aspects I'm missing?"
    91→
    92→**If No Input Documents:**
    93→"As your PM peer, I'm excited to help you shape {{project_name}}. Let me start by understanding what you want to build.
    94→
    95→**Tell me about what you want to create:**
    96→
    97→- What problem does it solve?
    98→- Who are you building this for?
    99→- What excites you most about this product?
   100→
   101→I'll be listening for signals to help us classify the project and domain so we can ask the right questions throughout our process."
   102→
   103→### 3. Listen for Classification Signals
   104→
   105→As the user describes their product, listen for and match against:
   106→
   107→#### Project Type Signals
   108→
   109→Compare user description against `detection_signals` from `project-types.csv`:
   110→
   111→- Look for keyword matches from semicolon-separated signals
   112→- Examples: "API,REST,GraphQL" → api_backend
   113→- Examples: "iOS,Android,app,mobile" → mobile_app
   114→- Store the best matching `project_type`
   115→
   116→#### Domain Signals
   117→
   118→Compare user description against `signals` from `domain-complexity.csv`:
   119→
   120→- Look for domain keyword matches
   121→- Examples: "medical,diagnostic,clinical" → healthcare
   122→- Examples: "payment,banking,trading" → fintech
   123→- Store the matched `domain` and `complexity_level`
   124→
   125→### 4. Enhanced Classification with Document Context
   126→
   127→Leverage both user input and document analysis for classification:
   128→
   129→**If Input Documents Exist:**
   130→"Based on your product brief and our discussion, I'm classifying this as:
   131→
   132→- **Project Type:** {project_type_from_brief_or_conversation}
   133→- **Domain:** {domain_from_brief_or_conversation}
   134→- **Complexity:** {complexity_from_brief_or_conversation}
   135→
   136→From your brief, I detected these classification signals:
   137→{{classification_signals_from_brief}}
   138→
   139→Combined with our conversation, this suggests the above classification. Does this sound right?"
   140→
   141→**If No Input Documents:**
   142→Present your classifications for user validation:
   143→"Based on our conversation, I'm hearing this as:
   144→
   145→- **Project Type:** {detected_project_type}
   146→- **Domain:** {detected_domain}
   147→- **Complexity:** {complexity_level}
   148→
   149→Does this sound right to you? I want to make sure we're on the same page before diving deeper."
   150→
   151→### 5. Identify What Makes It Special
   152→
   153→Leverage input documents for initial understanding, then refine:
   154→
   155→**If Input Documents Exist:**
   156→"From your product brief, I understand that what makes this special is:
   157→{{extracted_differentiator_from_brief}}
   158→
   159→Let's explore this deeper:
   160→
   161→- **Refinement needed:** Does this capture the essence correctly, or should we adjust it?
   162→- **Missing aspects:** Are there other differentiators that aren't captured in your brief?
   163→- **Evolution:** How has your thinking on this evolved since you wrote the brief?"
   164→
   165→**If No Input Documents:**
   166→Ask focused questions to capture the product's unique value:
   167→
   168→- "What would make users say 'this is exactly what I needed'?"
   169→- "What's the moment where users realize this is different/better?"
   170→- "What assumption about [problem space] are you challenging?"
   171→- "If this succeeds wildly, what changed for your users?"
   172→
   173→### 6. Generate Executive Summary Content
   174→
   175→Based on the conversation, prepare the content to append to the document:
   176→
   177→#### Content Structure:
   178→
   179→```markdown
   180→## Executive Summary
   181→
   182→{vision_alignment_content}
   183→
   184→### What Makes This Special
   185→
   186→{product_differentiator_content}
   187→
   188→## Project Classification
   189→
   190→**Technical Type:** {project_type}
   191→**Domain:** {domain}
   192→**Complexity:** {complexity_level}
   193→
   194→{project_classification_content}
   195→```
   196→
   197→### 7. Present Content and Menu
   198→
   199→Show the generated content to the user and present:
   200→"I've drafted our Executive Summary based on our conversation. This will be the first section of your PRD.
   201→
   202→**Here's what I'll add to the document:**
   203→
   204→[Show the complete markdown content from step 6]
   205→
   206→**What would you like to do?**
   207→[A] Advanced Elicitation - Let's dive deeper and refine this content
   208→[P] Party Mode - Bring in different perspectives to improve this
   209→[C] Continue - Save this and move to Success Criteria Definition (Step 3 of 10)"
   210→
   211→### 8. Handle Menu Selection
   212→
   213→#### If 'A' (Advanced Elicitation):
   214→
   215→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current content
   216→- Process the enhanced content that comes back
   217→- Ask user: "Accept these changes to the Executive Summary? (y/n)"
   218→- If yes: Update the content with improvements, then return to A/P/C menu
   219→- If no: Keep original content, then return to A/P/C menu
   220→
   221→#### If 'P' (Party Mode):
   222→
   223→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current content
   224→- Process the collaborative improvements that come back
   225→- Ask user: "Accept these changes to the Executive Summary? (y/n)"
   226→- If yes: Update the content with improvements, then return to A/P/C menu
   227→- If no: Keep original content, then return to A/P/C menu
   228→
   229→#### If 'C' (Continue):
   230→
   231→- Append the final content to `{output_folder}/prd.md`
   232→- Update frontmatter: `stepsCompleted: [1, 2]`
   233→- Load `./step-03-success.md`
   234→
   235→## APPEND TO DOCUMENT:
   236→
   237→When user selects 'C', append the content directly to the document using the structure from step 6.
   238→
   239→## SUCCESS METRICS:
   240→
   241→✅ Classification data loaded and used effectively
   242→✅ Input documents analyzed and leveraged for head start
   243→✅ User classifications validated and confirmed
   244→✅ Product differentiator clearly identified and refined
   245→✅ Executive summary content generated collaboratively with document context
   246→✅ A/P/C menu presented and handled correctly
   247→✅ Content properly appended to document when C selected
   248→
   249→## FAILURE MODES:
   250→
   251→❌ Skipping classification data loading and guessing classifications
   252→❌ Not leveraging existing input documents to accelerate discovery
   253→❌ Not validating classifications with user before proceeding
   254→❌ Generating executive summary without real user input
   255→❌ Missing the "what makes it special" discovery and refinement
   256→❌ Not presenting A/P/C menu after content generation
   257→❌ Appending content without user selecting 'C'
   258→
   259→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   260→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   261→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   262→
   263→## COMPLEXITY HANDLING:
   264→
   265→If `complexity_level = "high"`:
   266→
   267→- Note the `suggested_workflow` and `web_searches` from domain CSV
   268→- Consider mentioning domain research needs in classification section
   269→- Document complexity implications in project classification
   270→
   271→## NEXT STEP:
   272→
   273→After user selects 'C' and content is saved to document, load `installed_path/steps/step-03-success.md` to define success criteria.
   274→
   275→Remember: Do NOT proceed to step-03 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   276→