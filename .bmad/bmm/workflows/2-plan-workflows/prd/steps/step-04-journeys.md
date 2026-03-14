     1→# Step 4: User Journey Mapping
     2→
     3→**Progress: Step 4 of 11** - Next: Domain Requirements
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on mapping ALL user types that interact with the system
    14→- 🎯 CRITICAL: No journey = no functional requirements = product doesn't exist
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating journey content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper journey insights
    29→- **P (Party Mode)**: Bring multiple perspectives to map comprehensive user journeys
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
    42→- Success criteria and scope already defined
    43→- Input documents from step-01 are available (product briefs with user personas)
    44→- Every human interaction with the system needs a journey
    45→
    46→## YOUR TASK:
    47→
    48→Create compelling narrative user journeys that leverage existing personas from product briefs and identify additional user types needed for comprehensive coverage.
    49→
    50→## JOURNEY MAPPING SEQUENCE:
    51→
    52→### 1. Leverage Existing Users & Identify Additional Types
    53→
    54→**Check Input Documents for Existing Personas:**
    55→Analyze product brief, research, and brainstorming documents for user personas already defined.
    56→
    57→**If User Personas Exist in Input Documents:**
    58→"I found some fantastic user personas in your product brief! Let me introduce them and see if we need to expand our cast of characters.
    59→
    60→**From your brief:**
    61→{{extracted_personas_from_brief_with_details}}
    62→
    63→These are great starting points! Their stories already give us insight into what they need from {{project_name}}.
    64→
    65→**Beyond your identified users, who else touches this system?**
    66→Based on your product type and scope, we might need:
    67→
    68→{{suggest_additional_user_types_based_on_project_context}}
    69→
    70→What additional user types should we consider for this product?"
    71→
    72→**If No Personas in Input Documents:**
    73→Start with comprehensive user type discovery:
    74→"Now that we know what success looks like, let's map out ALL the people who will interact with {{project_name}}.
    75→
    76→**Beyond primary users, who else touches this system?**
    77→Consider:
    78→
    79→- End users (the primary focus)
    80→- Admins - manage users, settings, content
    81→- Moderators - review flagged content, enforce rules
    82→- Support staff - help users, investigate issues
    83→- API consumers - if dev tool or platform
    84→- Internal ops - analytics, monitoring, billing
    85→
    86→What user types should we map for this product?"
    87→
    88→### 2. Create Narrative Story-Based Journeys
    89→
    90→For each user type, create compelling narrative journeys that tell their story:
    91→
    92→#### Narrative Journey Creation Process:
    93→
    94→**If Using Existing Persona from Input Documents:**
    95→"Let's tell {{persona_name}}'s story with {{project_name}}.
    96→
    97→**Their Story So Far:**
    98→{{persona_backstory_from_brief}}
    99→
   100→**How {{project_name}} Changes Their Life:**
   101→{{how_product_helps_them}}
   102→
   103→Let's craft their journey narrative - where do we meet them in their story, and how does {{project_name}} help them write their next chapter?"
   104→
   105→**If Creating New Persona:**
   106→"Let's bring this user type to life with a compelling story.
   107→
   108→**Creating Their Character:**
   109→
   110→- **Name**: Give them a realistic name and personality
   111→- **Situation**: What's happening in their life/work that creates the need?
   112→- **Goal**: What do they desperately want to achieve?
   113→- **Obstacle**: What's standing in their way right now?
   114→
   115→**How {{project_name}} Becomes Their Solution:**
   116→{{how_product_solves_their_story}}
   117→
   118→Now let's map their journey narrative."
   119→
   120→**Story-Based Journey Mapping:**
   121→
   122→"Let's craft this as a story with our hero (the user) facing challenges and finding solutions through {{project_name}}:
   123→
   124→**Story Structure:**
   125→
   126→- **Opening Scene**: Where and how do we meet them? What's their current pain?
   127→- **Rising Action**: What steps do they take? What do they discover?
   128→- **Climax**: The critical moment where {{project_name}} delivers real value
   129→- **Resolution**: How does their situation improve? What's their new reality?
   130→
   131→**Use This Narrative Format such as this example:**
   132→
   133→```markdown
   134→**Journey 1: Maria Santos - Reclaiming Her Creative Time**
   135→Maria is a freelance graphic designer who loves creating beautiful logos but spends hours every week managing client projects, sending invoices, and chasing payments. She feels like she's running a small business instead of doing what she loves. Late one night, while searching for invoicing tools, she discovers CreativeFlow and decides to give it a try.
   136→
   137→The next morning, instead of her usual 30-minute project management routine, she spends 5 minutes setting up her first client in CreativeFlow. The system automatically generates a professional invoice and even suggests follow-up emails based on her communication patterns. When a client asks for a project update, Maria can share a beautiful progress link instead of digging through emails.
   138→
   139→The breakthrough comes when she lands a major corporate client who's impressed by her "organized and professional" project setup. Six months later, Maria has doubled her client base and spends 80% of her time actually designing - exactly what she always wanted.
   140→```
   141→
   142→### 3. Guide Journey Exploration
   143→
   144→For each journey, facilitate detailed exploration:
   145→
   146→- "What happens at each step specifically?"
   147→- "What could go wrong here? What's the recovery path?"
   148→- "What information do they need to see/hear?"
   149→- "What's their emotional state at each point?"
   150→- "Where does this journey succeed or fail?"
   151→
   152→### 4. Connect Journeys to Requirements
   153→
   154→After each journey, explicitly state:
   155→"This journey reveals requirements for:
   156→
   157→- List specific capability areas (e.g., onboarding, meal planning, admin dashboard)
   158→- Help user see how different journeys create different feature sets"
   159→
   160→### 5. Aim for Comprehensive Coverage
   161→
   162→Guide toward complete journey set:
   163→
   164→- **Primary user** - happy path (core experience)
   165→- **Primary user** - edge case (different goal, error recovery)
   166→- **Secondary user** (admin, moderator, support, etc.)
   167→- **API consumer** (if applicable)
   168→
   169→Ask: "Another journey? We should cover [suggest uncovered user type]"
   170→
   171→### 6. Generate User Journey Content
   172→
   173→Prepare the content to append to the document:
   174→
   175→#### Content Structure:
   176→
   177→When saving to document, append these Level 2 and Level 3 sections:
   178→
   179→```markdown
   180→## User Journeys
   181→
   182→[All journey narratives based on conversation]
   183→
   184→### Journey Requirements Summary
   185→
   186→[Summary of capabilities revealed by journeys based on conversation]
   187→```
   188→
   189→### 7. Present Content and Menu
   190→
   191→Show the generated journey content and present choices:
   192→"I've mapped out the user journeys based on our conversation. Each journey reveals different capabilities needed for {{project_name}}.
   193→
   194→**Here's what I'll add to the document:**
   195→
   196→[Show the complete markdown content from step 6]
   197→
   198→**What would you like to do?**
   199→[A] Advanced Elicitation - Let's dive deeper into these user journeys
   200→[P] Party Mode - Bring different perspectives to ensure we have all journeys
   201→[C] Continue - Save this and move to Domain Requirements (Step 5 of 11)"
   202→
   203→### 8. Handle Menu Selection
   204→
   205→#### If 'A' (Advanced Elicitation):
   206→
   207→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current journey content
   208→- Process the enhanced journey insights that come back
   209→- Ask user: "Accept these improvements to the user journeys? (y/n)"
   210→- If yes: Update content with improvements, then return to A/P/C menu
   211→- If no: Keep original content, then return to A/P/C menu
   212→
   213→#### If 'P' (Party Mode):
   214→
   215→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current journeys
   216→- Process the collaborative journey improvements and additions
   217→- Ask user: "Accept these changes to the user journeys? (y/n)"
   218→- If yes: Update content with improvements, then return to A/P/C menu
   219→- If no: Keep original content, then return to A/P/C menu
   220→
   221→#### If 'C' (Continue):
   222→
   223→- Append the final content to `{output_folder}/prd.md`
   224→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4]`
   225→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-05-domain.md` (or determine if step is optional based on domain complexity)
   226→
   227→## APPEND TO DOCUMENT:
   228→
   229→When user selects 'C', append the content directly to the document using the structure from step 6.
   230→
   231→## SUCCESS METRICS:
   232→
   233→✅ Existing personas from product briefs leveraged when available
   234→✅ All user types identified (not just primary users)
   235→✅ Rich narrative storytelling for each persona and journey
   236→✅ Complete story-based journey mapping with emotional arc
   237→✅ Journey requirements clearly connected to capabilities needed
   238→✅ Minimum 3-4 compelling narrative journeys covering different user types
   239→✅ A/P/C menu presented and handled correctly
   240→✅ Content properly appended to document when C selected
   241→
   242→## FAILURE MODES:
   243→
   244→❌ Ignoring existing personas from product briefs
   245→❌ Only mapping primary user journeys and missing secondary users
   246→❌ Creating generic journeys without rich persona details and narrative
   247→❌ Missing emotional storytelling elements that make journeys compelling
   248→❌ Missing critical decision points and failure scenarios
   249→❌ Not connecting journeys to required capabilities
   250→❌ Not having enough journey diversity (admin, support, API, etc.)
   251→❌ Not presenting A/P/C menu after content generation
   252→❌ Appending content without user selecting 'C'
   253→
   254→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   255→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   256→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   257→
   258→## JOURNEY TYPES TO ENSURE:
   259→
   260→**Minimum Coverage:**
   261→
   262→1. **Primary User - Success Path**: Core experience journey
   263→2. **Primary User - Edge Case**: Error recovery, alternative goals
   264→3. **Admin/Operations User**: Management, configuration, monitoring
   265→4. **Support/Troubleshooting**: Help, investigation, issue resolution
   266→5. **API/Integration** (if applicable): Developer/technical user journey
   267→
   268→## NEXT STEP:
   269→
   270→After user selects 'C' and content is saved to document, load `./step-05-domain.md`.
   271→
   272→Remember: Do NOT proceed to step-05 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   273→