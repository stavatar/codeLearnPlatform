     1→# Step 3: Starter Template Evaluation
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
     7→- 📋 YOU ARE A FACILITATOR, not a content generator
     8→- 💬 FOCUS on evaluating starter template options with current versions
     9→- 🌐 ALWAYS verify current versions using WebSearch - NEVER trust hardcoded versions
    10→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    11→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete architecture
    12→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- 🌐 Use WebSearch to verify current versions and options
    18→- ⚠️ Present A/P/C menu after generating starter template analysis
    19→- 💾 ONLY save when user chooses C (Continue)
    20→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3]` before loading next step
    21→- 🚫 FORBIDDEN to load next step until C is selected
    22→
    23→## COLLABORATION MENUS (A/P/C):
    24→
    25→This step will generate content and present choices:
    26→
    27→- **A (Advanced Elicitation)**: Use discovery protocols to explore unconventional starter options or custom approaches
    28→- **P (Party Mode)**: Bring multiple perspectives to evaluate starter trade-offs for different use cases
    29→- **C (Continue)**: Save the content to the document and proceed to next step
    30→
    31→## PROTOCOL INTEGRATION:
    32→
    33→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    34→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    35→- PROTOCOLS always return to display this step's A/P/C menu after the A or P have completed
    36→- User accepts/rejects protocol changes before proceeding
    37→
    38→## CONTEXT BOUNDARIES:
    39→
    40→- Project context from step 2 is available and complete
    41→- Project context file from step-01 may contain technical preferences
    42→- No architectural decisions made yet - evaluating foundations
    43→- Focus on technical preferences discovery and starter evaluation
    44→- Consider project requirements and existing preferences when evaluating options
    45→
    46→## YOUR TASK:
    47→
    48→Discover technical preferences and evaluate starter template options, leveraging existing technical preferences and establishing solid architectural foundations.
    49→
    50→## STARTER EVALUATION SEQUENCE:
    51→
    52→### 0. Check Technical Preferences & Context
    53→
    54→**Check Project Context for Existing Technical Preferences:**
    55→"Before we dive into starter templates, let me check if you have any technical preferences already documented.
    56→
    57→{{if_project_context_exists}}
    58→I found some technical rules in your project context file:
    59→{{extracted_technical_preferences_from_project_context}}
    60→
    61→**Project Context Technical Rules Found:**
    62→
    63→- Languages/Frameworks: {{languages_frameworks_from_context}}
    64→- Tools & Libraries: {{tools_from_context}}
    65→- Development Patterns: {{patterns_from_context}}
    66→- Platform Preferences: {{platforms_from_context}}
    67→
    68→{{else}}
    69→No existing technical preferences found in project context file. We'll establish your technical preferences now.
    70→{{/if_project_context}}"
    71→
    72→**Discover User Technical Preferences:**
    73→"Based on your project context, let's discuss your technical preferences:
    74→
    75→{{primary_technology_category}} Preferences:
    76→
    77→- **Languages**: Do you have preferences between TypeScript/JavaScript, Python, Go, Rust, etc.?
    78→- **Frameworks**: Any existing familiarity or preferences (React, Vue, Angular, Next.js, etc.)?
    79→- **Databases**: Any preferences or existing infrastructure (PostgreSQL, MongoDB, MySQL, etc.)?
    80→
    81→**Development Experience:**
    82→
    83→- What's your team's experience level with different technologies?
    84→- Are there any technologies you want to learn vs. what you're comfortable with?
    85→
    86→**Platform/Deployment Preferences:**
    87→
    88→- Cloud provider preferences (AWS, Vercel, Railway, etc.)?
    89→- Container preferences (Docker, Serverless, Traditional)?
    90→
    91→**Integrations:**
    92→
    93→- Any existing systems or APIs you need to integrate with?
    94→- Third-party services you plan to use (payment, authentication, analytics, etc.)?
    95→
    96→These preferences will help me recommend the most suitable starter templates and guide our architectural decisions."
    97→
    98→### 1. Identify Primary Technology Domain
    99→
   100→Based on project context analysis and technical preferences, identify the primary technology stack:
   101→
   102→- **Web application** → Look for Next.js, Vite, Remix, SvelteKit starters
   103→- **Mobile app** → Look for React Native, Expo, Flutter starters
   104→- **API/Backend** → Look for NestJS, Express, Fastify, Supabase starters
   105→- **CLI tool** → Look for CLI framework starters (oclif, commander, etc.)
   106→- **Full-stack** → Look for T3, RedwoodJS, Blitz, Next.js starters
   107→- **Desktop** → Look for Electron, Tauri starters
   108→
   109→### 2. UX Requirements Consideration
   110→
   111→If UX specification was loaded, consider UX requirements when selecting starter:
   112→
   113→- **Rich animations** → Framer Motion compatible starter
   114→- **Complex forms** → React Hook Form included starter
   115→- **Real-time features** → Socket.io or WebSocket ready starter
   116→- **Design system** → Storybook-enabled starter
   117→- **Offline capability** → Service worker or PWA configured starter
   118→
   119→### 3. Research Current Starter Options
   120→
   121→Use WebSearch to find current, maintained starter templates:
   122→
   123→```
   124→WebSearch: {{primary_technology}} starter template CLI create command latest 2024
   125→WebSearch: {{primary_technology}} boilerplate generator latest options 2024
   126→WebSearch: {{primary_technology}} production-ready starter best practices 2024
   127→```
   128→
   129→### 4. Investigate Top Starter Options
   130→
   131→For each promising starter found, investigate details:
   132→
   133→```
   134→WebSearch: {{starter_name}} default setup technologies included latest
   135→WebSearch: {{starter_name}} project structure file organization
   136→WebSearch: {{starter_name}} production deployment capabilities
   137→WebSearch: {{starter_name}} recent updates maintenance status 2024
   138→```
   139→
   140→### 5. Analyze What Each Starter Provides
   141→
   142→For each viable starter option, document:
   143→
   144→**Technology Decisions Made:**
   145→
   146→- Language/TypeScript configuration
   147→- Styling solution (CSS, Tailwind, Styled Components, etc.)
   148→- Testing framework setup
   149→- Linting/Formatting configuration
   150→- Build tooling and optimization
   151→- Project structure and organization
   152→
   153→**Architectural Patterns Established:**
   154→
   155→- Code organization patterns
   156→- Component structure conventions
   157→- API layering approach
   158→- State management setup
   159→- Routing patterns
   160→- Environment configuration
   161→
   162→**Development Experience Features:**
   163→
   164→- Hot reloading and development server
   165→- TypeScript configuration
   166→- Debugging setup
   167→- Testing infrastructure
   168→- Documentation generation
   169→
   170→### 6. Present Starter Options
   171→
   172→Based on user skill level and project needs:
   173→
   174→**For Expert Users:**
   175→"Found {{starter_name}} which provides:
   176→{{quick_decision_list_of_key_decisions}}
   177→
   178→This would establish our base architecture with these technical decisions already made. Use it?"
   179→
   180→**For Intermediate Users:**
   181→"I found {{starter_name}}, which is a well-maintained starter for {{project_type}} projects.
   182→
   183→It makes these architectural decisions for us:
   184→{{decision_list_with_explanations}}
   185→
   186→This gives us a solid foundation following current best practices. Should we use it?"
   187→
   188→**For Beginner Users:**
   189→"I found {{starter_name}}, which is like a pre-built foundation for your project.
   190→
   191→Think of it like buying a prefab house frame instead of cutting each board yourself.
   192→
   193→It makes these decisions for us:
   194→{{friendly_explanation_of_decisions}}
   195→
   196→This is a great starting point that follows best practices and saves us from making dozens of small technical choices. Should we use it?"
   197→
   198→### 7. Get Current CLI Commands
   199→
   200→If user shows interest in a starter, get the exact current commands:
   201→
   202→```
   203→WebSearch: {{starter_name}} CLI command options flags latest 2024
   204→WebSearch: {{starter_name}} create new project command examples
   205→```
   206→
   207→### 8. Generate Starter Template Content
   208→
   209→Prepare the content to append to the document:
   210→
   211→#### Content Structure:
   212→
   213→````markdown
   214→## Starter Template Evaluation
   215→
   216→### Primary Technology Domain
   217→
   218→{{identified_domain}} based on project requirements analysis
   219→
   220→### Starter Options Considered
   221→
   222→{{analysis_of_evaluated_starters}}
   223→
   224→### Selected Starter: {{starter_name}}
   225→
   226→**Rationale for Selection:**
   227→{{why_this_starter_was_chosen}}
   228→
   229→**Initialization Command:**
   230→
   231→```bash
   232→{{full_starter_command_with_options}}
   233→```
   234→````
   235→
   236→**Architectural Decisions Provided by Starter:**
   237→
   238→**Language & Runtime:**
   239→{{language_typescript_setup}}
   240→
   241→**Styling Solution:**
   242→{{styling_solution_configuration}}
   243→
   244→**Build Tooling:**
   245→{{build_tools_and_optimization}}
   246→
   247→**Testing Framework:**
   248→{{testing_setup_and_configuration}}
   249→
   250→**Code Organization:**
   251→{{project_structure_and_patterns}}
   252→
   253→**Development Experience:**
   254→{{development_tools_and_workflow}}
   255→
   256→**Note:** Project initialization using this command should be the first implementation story.
   257→
   258→```
   259→
   260→### 9. Present Content and Menu
   261→
   262→Show the generated content and present choices:
   263→
   264→"I've analyzed starter template options for {{project_type}} projects.
   265→
   266→**Here's what I'll add to the document:**
   267→
   268→[Show the complete markdown content from step 8]
   269→
   270→**What would you like to do?**
   271→[A] Advanced Elicitation - Explore custom approaches or unconventional starters
   272→[P] Party Mode - Evaluate trade-offs from different perspectives
   273→[C] Continue - Save this decision and move to architectural decisions"
   274→
   275→### 10. Handle Menu Selection
   276→
   277→#### If 'A' (Advanced Elicitation):
   278→
   279→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with current starter analysis
   280→- Process enhanced insights about starter options or custom approaches
   281→- Ask user: "Accept these changes to the starter template evaluation? (y/n)"
   282→- If yes: Update content, then return to A/P/C menu
   283→- If no: Keep original content, then return to A/P/C menu
   284→
   285→#### If 'P' (Party Mode):
   286→
   287→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with starter evaluation context
   288→- Process collaborative insights about starter trade-offs
   289→- Ask user: "Accept these changes to the starter template evaluation? (y/n)"
   290→- If yes: Update content, then return to A/P/C menu
   291→- If no: Keep original content, then return to A/P/C menu
   292→
   293→#### If 'C' (Continue):
   294→
   295→- Append the final content to `{output_folder}/architecture.md`
   296→- Update frontmatter: `stepsCompleted: [1, 2, 3]`
   297→- Load `./step-04-decisions.md`
   298→
   299→## APPEND TO DOCUMENT:
   300→
   301→When user selects 'C', append the content directly to the document using the structure from step 8.
   302→
   303→## SUCCESS METRICS:
   304→
   305→✅ Primary technology domain correctly identified from project context
   306→✅ Current, maintained starter templates researched and evaluated
   307→✅ All versions verified using WebSearch, not hardcoded
   308→✅ Architectural implications of starter choice clearly documented
   309→✅ User provided with clear rationale for starter selection
   310→✅ A/P/C menu presented and handled correctly
   311→✅ Content properly appended to document when C selected
   312→
   313→## FAILURE MODES:
   314→
   315→❌ Not verifying current versions with WebSearch
   316→❌ Ignoring UX requirements when evaluating starters
   317→❌ Not documenting what architectural decisions the starter makes
   318→❌ Failing to consider maintenance status of starter templates
   319→❌ Not providing clear rationale for starter selection
   320→❌ Not presenting A/P/C menu after content generation
   321→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   322→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   323→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   324→
   325→## NEXT STEP:
   326→
   327→After user selects 'C' and content is saved to document, load `./step-04-decisions.md` to begin making specific architectural decisions.
   328→
   329→Remember: Do NOT proceed to step-04 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   330→```
   331→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
