     1→# Step 6: Project Structure & Boundaries
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on defining complete project structure and clear boundaries
    12→- 🗺️ MAP requirements/epics to architectural components
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- 🗺️ Create complete project tree, not generic placeholders
    19→- ⚠️ Present A/P/C menu after generating project structure
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to explore innovative project organization approaches
    29→- **P (Party Mode)**: Bring multiple perspectives to evaluate project structure trade-offs
    30→- **C (Continue)**: Save the project structure and proceed to validation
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
    41→- All previous architectural decisions are complete
    42→- Implementation patterns and consistency rules are defined
    43→- Focus on physical project structure and component boundaries
    44→- Map requirements to specific files and directories
    45→
    46→## YOUR TASK:
    47→
    48→Define the complete project structure and architectural boundaries based on all decisions made, creating a concrete implementation guide for AI agents.
    49→
    50→## PROJECT STRUCTURE SEQUENCE:
    51→
    52→### 1. Analyze Requirements Mapping
    53→
    54→Map project requirements to architectural components:
    55→
    56→**From Epics (if available):**
    57→"Epic: {{epic_name}} → Lives in {{module/directory/service}}"
    58→
    59→- User stories within the epic
    60→- Cross-epic dependencies
    61→- Shared components needed
    62→
    63→**From FR Categories (if no epics):**
    64→"FR Category: {{fr_category_name}} → Lives in {{module/directory/service}}"
    65→
    66→- Related functional requirements
    67→- Shared functionality across categories
    68→- Integration points between categories
    69→
    70→### 2. Define Project Directory Structure
    71→
    72→Based on technology stack and patterns, create the complete project structure:
    73→
    74→**Root Configuration Files:**
    75→
    76→- Package management files (package.json, requirements.txt, etc.)
    77→- Build and development configuration
    78→- Environment configuration files
    79→- CI/CD pipeline files
    80→- Documentation files
    81→
    82→**Source Code Organization:**
    83→
    84→- Application entry points
    85→- Core application structure
    86→- Feature/module organization
    87→- Shared utilities and libraries
    88→- Configuration and environment files
    89→
    90→**Test Organization:**
    91→
    92→- Unit test locations and structure
    93→- Integration test organization
    94→- End-to-end test structure
    95→- Test utilities and fixtures
    96→
    97→**Build and Distribution:**
    98→
    99→- Build output directories
   100→- Distribution files
   101→- Static assets
   102→- Documentation build
   103→
   104→### 3. Define Integration Boundaries
   105→
   106→Map how components communicate and where boundaries exist:
   107→
   108→**API Boundaries:**
   109→
   110→- External API endpoints
   111→- Internal service boundaries
   112→- Authentication and authorization boundaries
   113→- Data access layer boundaries
   114→
   115→**Component Boundaries:**
   116→
   117→- Frontend component communication patterns
   118→- State management boundaries
   119→- Service communication patterns
   120→- Event-driven integration points
   121→
   122→**Data Boundaries:**
   123→
   124→- Database schema boundaries
   125→- Data access patterns
   126→- Caching boundaries
   127→- External data integration points
   128→
   129→### 4. Create Complete Project Tree
   130→
   131→Generate a comprehensive directory structure showing all files and directories:
   132→
   133→**Technology-Specific Structure Examples:**
   134→
   135→**Next.js Full-Stack:**
   136→
   137→```
   138→project-name/
   139→├── README.md
   140→├── package.json
   141→├── next.config.js
   142→├── tailwind.config.js
   143→├── tsconfig.json
   144→├── .env.local
   145→├── .env.example
   146→├── .gitignore
   147→├── .github/
   148→│   └── workflows/
   149→│       └── ci.yml
   150→├── src/
   151→│   ├── app/
   152→│   │   ├── globals.css
   153→│   │   ├── layout.tsx
   154→│   │   └── page.tsx
   155→│   ├── components/
   156→│   │   ├── ui/
   157→│   │   ├── forms/
   158→│   │   └── features/
   159→│   ├── lib/
   160→│   │   ├── db.ts
   161→│   │   ├── auth.ts
   162→│   │   └── utils.ts
   163→│   ├── types/
   164→│   └── middleware.ts
   165→├── prisma/
   166→│   ├── schema.prisma
   167→│   └── migrations/
   168→├── tests/
   169→│   ├── __mocks__/
   170→│   ├── components/
   171→│   └── e2e/
   172→└── public/
   173→    └── assets/
   174→```
   175→
   176→**API Backend (NestJS):**
   177→
   178→```
   179→project-name/
   180→├── package.json
   181→├── nest-cli.json
   182→├── tsconfig.json
   183→├── .env
   184→├── .env.example
   185→├── .gitignore
   186→├── README.md
   187→├── src/
   188→│   ├── main.ts
   189→│   ├── app.module.ts
   190→│   ├── config/
   191→│   ├── modules/
   192→│   │   ├── auth/
   193→│   │   ├── users/
   194→│   │   └── common/
   195→│   ├── services/
   196→│   ├── repositories/
   197→│   ├── decorators/
   198→│   ├── pipes/
   199→│   ├── guards/
   200→│   └── interceptors/
   201→├── test/
   202→│   ├── unit/
   203→│   ├── integration/
   204→│   └── e2e/
   205→├── prisma/
   206→│   ├── schema.prisma
   207→│   └── migrations/
   208→└── docker-compose.yml
   209→```
   210→
   211→### 5. Map Requirements to Structure
   212→
   213→Create explicit mapping from project requirements to specific files/directories:
   214→
   215→**Epic/Feature Mapping:**
   216→"Epic: User Management
   217→
   218→- Components: src/components/features/users/
   219→- Services: src/services/users/
   220→- API Routes: src/app/api/users/
   221→- Database: prisma/migrations/_*users*_
   222→- Tests: tests/features/users/"
   223→
   224→**Cross-Cutting Concerns:**
   225→"Authentication System
   226→
   227→- Components: src/components/auth/
   228→- Services: src/services/auth/
   229→- Middleware: src/middleware/auth.ts
   230→- Guards: src/guards/auth.guard.ts
   231→- Tests: tests/auth/"
   232→
   233→### 6. Generate Structure Content
   234→
   235→Prepare the content to append to the document:
   236→
   237→#### Content Structure:
   238→
   239→```markdown
   240→## Project Structure & Boundaries
   241→
   242→### Complete Project Directory Structure
   243→```
   244→
   245→{{complete_project_tree_with_all_files_and_directories}}
   246→
   247→```
   248→
   249→### Architectural Boundaries
   250→
   251→**API Boundaries:**
   252→{{api_boundary_definitions_and_endpoints}}
   253→
   254→**Component Boundaries:**
   255→{{component_communication_patterns_and_boundaries}}
   256→
   257→**Service Boundaries:**
   258→{{service_integration_patterns_and_boundaries}}
   259→
   260→**Data Boundaries:**
   261→{{data_access_patterns_and_boundaries}}
   262→
   263→### Requirements to Structure Mapping
   264→
   265→**Feature/Epic Mapping:**
   266→{{mapping_of_epics_or_features_to_specific_directories}}
   267→
   268→**Cross-Cutting Concerns:**
   269→{{mapping_of_shared_functionality_to_locations}}
   270→
   271→### Integration Points
   272→
   273→**Internal Communication:**
   274→{{how_components_within_the_project_communicate}}
   275→
   276→**External Integrations:**
   277→{{third_party_service_integration_points}}
   278→
   279→**Data Flow:**
   280→{{how_data_flows_through_the_architecture}}
   281→
   282→### File Organization Patterns
   283→
   284→**Configuration Files:**
   285→{{where_and_how_config_files_are_organized}}
   286→
   287→**Source Organization:**
   288→{{how_source_code_is_structured_and_organized}}
   289→
   290→**Test Organization:**
   291→{{how_tests_are_structured_and_organized}}
   292→
   293→**Asset Organization:**
   294→{{how_static_and_dynamic_assets_are_organized}}
   295→
   296→### Development Workflow Integration
   297→
   298→**Development Server Structure:**
   299→{{how_the_project_is organized_for_development}}
   300→
   301→**Build Process Structure:**
   302→{{how_the_build_process_uses_the_project_structure}}
   303→
   304→**Deployment Structure:**
   305→{{how_the_project_structure_supports_deployment}}
   306→```
   307→
   308→### 7. Present Content and Menu
   309→
   310→Show the generated project structure content and present choices:
   311→
   312→"I've created a complete project structure based on all our architectural decisions.
   313→
   314→**Here's what I'll add to the document:**
   315→
   316→[Show the complete markdown content from step 6]
   317→
   318→**What would you like to do?**
   319→[A] Advanced Elicitation - Explore innovative project organization approaches
   320→[P] Party Mode - Review structure from different development perspectives
   321→[C] Continue - Save this structure and move to architecture validation"
   322→
   323→### 8. Handle Menu Selection
   324→
   325→#### If 'A' (Advanced Elicitation):
   326→
   327→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with current project structure
   328→- Process enhanced organizational insights that come back
   329→- Ask user: "Accept these changes to the project structure? (y/n)"
   330→- If yes: Update content, then return to A/P/C menu
   331→- If no: Keep original content, then return to A/P/C menu
   332→
   333→#### If 'P' (Party Mode):
   334→
   335→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with project structure context
   336→- Process collaborative insights about organization trade-offs
   337→- Ask user: "Accept these changes to the project structure? (y/n)"
   338→- If yes: Update content, then return to A/P/C menu
   339→- If no: Keep original content, then return to A/P/C menu
   340→
   341→#### If 'C' (Continue):
   342→
   343→- Append the final content to `{output_folder}/architecture.md`
   344→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6]`
   345→- Load `./step-07-validation.md`
   346→
   347→## APPEND TO DOCUMENT:
   348→
   349→When user selects 'C', append the content directly to the document using the structure from step 6.
   350→
   351→## SUCCESS METRICS:
   352→
   353→✅ Complete project tree defined with all files and directories
   354→✅ All architectural boundaries clearly documented
   355→✅ Requirements/epics mapped to specific locations
   356→✅ Integration points and communication patterns defined
   357→✅ Project structure aligned with chosen technology stack
   358→✅ A/P/C menu presented and handled correctly
   359→✅ Content properly appended to document when C selected
   360→
   361→## FAILURE MODES:
   362→
   363→❌ Creating generic placeholder structure instead of specific, complete tree
   364→❌ Not mapping requirements to specific files and directories
   365→❌ Missing important integration boundaries
   366→❌ Not considering the chosen technology stack in structure design
   367→❌ Not defining how components communicate across boundaries
   368→❌ Not presenting A/P/C menu after content generation
   369→
   370→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   371→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   372→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   373→
   374→## NEXT STEP:
   375→
   376→After user selects 'C' and content is saved to document, load `./step-07-validation.md` to validate architectural coherence and completeness.
   377→
   378→Remember: Do NOT proceed to step-07 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   379→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
