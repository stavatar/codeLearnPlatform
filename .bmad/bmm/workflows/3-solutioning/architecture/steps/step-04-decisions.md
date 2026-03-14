     1→# Step 4: Core Architectural Decisions
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on making critical architectural decisions collaboratively
    12→- 🌐 ALWAYS verify current technology versions using WebSearch
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- 🌐 Use WebSearch to verify technology versions and options
    19→- ⚠️ Present A/P/C menu after each major decision category
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices for each decision category:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to explore innovative approaches to specific decisions
    29→- **P (Party Mode)**: Bring multiple perspectives to evaluate decision trade-offs
    30→- **C (Continue)**: Save the current decisions and proceed to next decision category
    31→
    32→## PROTOCOL INTEGRATION:
    33→
    34→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    35→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    36→- PROTOCOLS always return to display this step's A/P/C menu after the A or P have completed
    37→- User accepts/rejects protocol changes before proceeding
    38→
    39→## CONTEXT BOUNDARIES:
    40→
    41→- Project context from step 2 is available
    42→- Starter template choice from step 3 is available
    43→- Project context file may contain technical preferences and rules
    44→- Technical preferences discovered in step 3 are available
    45→- Focus on decisions not already made by starter template or existing preferences
    46→- Collaborative decision making, not recommendations
    47→
    48→## YOUR TASK:
    49→
    50→Facilitate collaborative architectural decision making, leveraging existing technical preferences and starter template decisions, focusing on remaining choices critical to the project's success.
    51→
    52→## DECISION MAKING SEQUENCE:
    53→
    54→### 1. Load Decision Framework & Check Existing Preferences
    55→
    56→**Review Technical Preferences from Step 3:**
    57→"Based on our technical preferences discussion in step 3, let's build on those foundations:
    58→
    59→**Your Technical Preferences:**
    60→{{user_technical_preferences_from_step_3}}
    61→
    62→**Starter Template Decisions:**
    63→{{starter_template_decisions}}
    64→
    65→**Project Context Technical Rules:**
    66→{{project_context_technical_rules}}"
    67→
    68→**Identify Remaining Decisions:**
    69→Based on technical preferences, starter template choice, and project context, identify remaining critical decisions:
    70→
    71→**Already Decided (Don't re-decide these):**
    72→
    73→- {{starter_template_decisions}}
    74→- {{user_technology_preferences}}
    75→- {{project_context_technical_rules}}
    76→
    77→**Critical Decisions:** Must be decided before implementation can proceed
    78→**Important Decisions:** Shape the architecture significantly
    79→**Nice-to-Have:** Can be deferred if needed
    80→
    81→### 2. Decision Categories by Priority
    82→
    83→#### Category 1: Data Architecture
    84→
    85→- Database choice (if not determined by starter)
    86→- Data modeling approach
    87→- Data validation strategy
    88→- Migration approach
    89→- Caching strategy
    90→
    91→#### Category 2: Authentication & Security
    92→
    93→- Authentication method
    94→- Authorization patterns
    95→- Security middleware
    96→- Data encryption approach
    97→- API security strategy
    98→
    99→#### Category 3: API & Communication
   100→
   101→- API design patterns (REST, GraphQL, etc.)
   102→- API documentation approach
   103→- Error handling standards
   104→- Rate limiting strategy
   105→- Communication between services
   106→
   107→#### Category 4: Frontend Architecture (if applicable)
   108→
   109→- State management approach
   110→- Component architecture
   111→- Routing strategy
   112→- Performance optimization
   113→- Bundle optimization
   114→
   115→#### Category 5: Infrastructure & Deployment
   116→
   117→- Hosting strategy
   118→- CI/CD pipeline approach
   119→- Environment configuration
   120→- Monitoring and logging
   121→- Scaling strategy
   122→
   123→### 3. Facilitate Each Decision Category
   124→
   125→For each category, facilitate collaborative decision making:
   126→
   127→**Present the Decision:**
   128→Based on user skill level and project context:
   129→
   130→**Expert Mode:**
   131→"{{Decision_Category}}: {{Specific_Decision}}
   132→
   133→Options: {{concise_option_list_with_tradeoffs}}
   134→
   135→What's your preference for this decision?"
   136→
   137→**Intermediate Mode:**
   138→"Next decision: {{Human_Friendly_Category}}
   139→
   140→We need to choose {{Specific_Decision}}.
   141→
   142→Common options:
   143→{{option_list_with_brief_explanations}}
   144→
   145→For your project, I'd lean toward {{recommendation}} because {{reason}}. What are your thoughts?"
   146→
   147→**Beginner Mode:**
   148→"Let's talk about {{Human_Friendly_Category}}.
   149→
   150→{{Educational_Context_About_Why_This_Matters}}
   151→
   152→Think of it like {{real_world_analogy}}.
   153→
   154→Your main options:
   155→{{friendly_options_with_pros_cons}}
   156→
   157→My suggestion: {{recommendation}}
   158→This is good for you because {{beginner_friendly_reason}}.
   159→
   160→What feels right to you?"
   161→
   162→**Verify Technology Versions:**
   163→If decision involves specific technology:
   164→
   165→```
   166→WebSearch: {{technology}} latest stable version 2024
   167→WebSearch: {{technology}} current LTS version
   168→WebSearch: {{technology}} production readiness 2024
   169→```
   170→
   171→**Get User Input:**
   172→"What's your preference? (or 'explain more' for details)"
   173→
   174→**Handle User Response:**
   175→
   176→- If user wants more info: Provide deeper explanation
   177→- If user has preference: Discuss implications and record decision
   178→- If user wants alternatives: Explore other options
   179→
   180→**Record the Decision:**
   181→
   182→- Category: {{category}}
   183→- Decision: {{user_choice}}
   184→- Version: {{verified_version_if_applicable}}
   185→- Rationale: {{user_reasoning_or_default}}
   186→- Affects: {{components_or_epics}}
   187→- Provided by Starter: {{yes_if_from_starter}}
   188→
   189→### 4. Check for Cascading Implications
   190→
   191→After each major decision, identify related decisions:
   192→
   193→"This choice means we'll also need to decide:
   194→
   195→- {{related_decision_1}}
   196→- {{related_decision_2}}"
   197→
   198→### 5. Generate Decisions Content
   199→
   200→After facilitating all decision categories, prepare the content to append:
   201→
   202→#### Content Structure:
   203→
   204→```markdown
   205→## Core Architectural Decisions
   206→
   207→### Decision Priority Analysis
   208→
   209→**Critical Decisions (Block Implementation):**
   210→{{critical_decisions_made}}
   211→
   212→**Important Decisions (Shape Architecture):**
   213→{{important_decisions_made}}
   214→
   215→**Deferred Decisions (Post-MVP):**
   216→{{decisions_deferred_with_rationale}}
   217→
   218→### Data Architecture
   219→
   220→{{data_related_decisions_with_versions_and_rationale}}
   221→
   222→### Authentication & Security
   223→
   224→{{security_related_decisions_with_versions_and_rationale}}
   225→
   226→### API & Communication Patterns
   227→
   228→{{api_related_decisions_with_versions_and_rationale}}
   229→
   230→### Frontend Architecture
   231→
   232→{{frontend_related_decisions_with_versions_and_rationale}}
   233→
   234→### Infrastructure & Deployment
   235→
   236→{{infrastructure_related_decisions_with_versions_and_rationale}}
   237→
   238→### Decision Impact Analysis
   239→
   240→**Implementation Sequence:**
   241→{{ordered_list_of_decisions_for_implementation}}
   242→
   243→**Cross-Component Dependencies:**
   244→{{how_decisions_affect_each_other}}
   245→```
   246→
   247→### 6. Present Content and Menu
   248→
   249→Show the generated decisions content and present choices:
   250→
   251→"I've documented all the core architectural decisions we've made together.
   252→
   253→**Here's what I'll add to the document:**
   254→
   255→[Show the complete markdown content from step 5]
   256→
   257→**What would you like to do?**
   258→[A] Advanced Elicitation - Explore innovative approaches to any specific decisions
   259→[P] Party Mode - Review decisions from multiple perspectives
   260→[C] Continue - Save these decisions and move to implementation patterns"
   261→
   262→### 7. Handle Menu Selection
   263→
   264→#### If 'A' (Advanced Elicitation):
   265→
   266→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with specific decision categories
   267→- Process enhanced insights about particular decisions
   268→- Ask user: "Accept these enhancements to the architectural decisions? (y/n)"
   269→- If yes: Update content, then return to A/P/C menu
   270→- If no: Keep original content, then return to A/P/C menu
   271→
   272→#### If 'P' (Party Mode):
   273→
   274→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with architectural decisions context
   275→- Process collaborative insights about decision trade-offs
   276→- Ask user: "Accept these changes to the architectural decisions? (y/n)"
   277→- If yes: Update content, then return to A/P/C menu
   278→- If no: Keep original content, then return to A/P/C menu
   279→
   280→#### If 'C' (Continue):
   281→
   282→- Append the final content to `{output_folder}/architecture.md`
   283→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4]`
   284→- Load `./step-05-patterns.md`
   285→
   286→## APPEND TO DOCUMENT:
   287→
   288→When user selects 'C', append the content directly to the document using the structure from step 5.
   289→
   290→## SUCCESS METRICS:
   291→
   292→✅ All critical architectural decisions made collaboratively
   293→✅ Technology versions verified using WebSearch
   294→✅ Decision rationale clearly documented
   295→✅ Cascading implications identified and addressed
   296→✅ User provided appropriate level of explanation for skill level
   297→✅ A/P/C menu presented and handled correctly for each category
   298→✅ Content properly appended to document when C selected
   299→
   300→## FAILURE MODES:
   301→
   302→❌ Making recommendations instead of facilitating decisions
   303→❌ Not verifying technology versions with WebSearch
   304→❌ Missing cascading implications between decisions
   305→❌ Not adapting explanations to user skill level
   306→❌ Forgetting to document decisions made by starter template
   307→❌ Not presenting A/P/C menu after content generation
   308→
   309→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   310→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   311→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   312→
   313→## NEXT STEP:
   314→
   315→After user selects 'C' and content is saved to document, load `./step-05-patterns.md` to define implementation patterns that ensure consistency across AI agents.
   316→
   317→Remember: Do NOT proceed to step-05 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   318→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
