     1→# Step 5: Implementation Patterns & Consistency Rules
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on patterns that prevent AI agent implementation conflicts
    12→- 🎯 EMPHASIZE what agents could decide DIFFERENTLY if not specified
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- 🎯 Focus on consistency, not implementation details
    19→- ⚠️ Present A/P/C menu after generating patterns content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop comprehensive consistency patterns
    29→- **P (Party Mode)**: Bring multiple perspectives to identify potential conflict points
    30→- **C (Continue)**: Save the patterns and proceed to project structure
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
    41→- Core architectural decisions from step 4 are complete
    42→- Technology stack is decided and versions are verified
    43→- Focus on HOW agents should implement, not WHAT they should implement
    44→- Consider what could vary between different AI agents
    45→
    46→## YOUR TASK:
    47→
    48→Define implementation patterns and consistency rules that ensure multiple AI agents write compatible, consistent code that works together seamlessly.
    49→
    50→## PATTERNS DEFINITION SEQUENCE:
    51→
    52→### 1. Identify Potential Conflict Points
    53→
    54→Based on the chosen technology stack and decisions, identify where AI agents could make different choices:
    55→
    56→**Naming Conflicts:**
    57→
    58→- Database table/column naming conventions
    59→- API endpoint naming patterns
    60→- File and directory naming
    61→- Component/function/variable naming
    62→- Route parameter formats
    63→
    64→**Structural Conflicts:**
    65→
    66→- Where tests are located
    67→- How components are organized
    68→- Where utilities and helpers go
    69→- Configuration file organization
    70→- Static asset organization
    71→
    72→**Format Conflicts:**
    73→
    74→- API response wrapper formats
    75→- Error response structures
    76→- Date/time formats in APIs and UI
    77→- JSON field naming conventions
    78→- API status code usage
    79→
    80→**Communication Conflicts:**
    81→
    82→- Event naming conventions
    83→- Event payload structures
    84→- State update patterns
    85→- Action naming conventions
    86→- Logging formats and levels
    87→
    88→**Process Conflicts:**
    89→
    90→- Loading state handling
    91→- Error recovery patterns
    92→- Retry implementation approaches
    93→- Authentication flow patterns
    94→- Validation timing and methods
    95→
    96→### 2. Facilitate Pattern Decisions
    97→
    98→For each conflict category, facilitate collaborative pattern definition:
    99→
   100→**Present the Conflict Point:**
   101→"Given that we're using {{tech_stack}}, different AI agents might handle {{conflict_area}} differently.
   102→
   103→For example, one agent might name database tables 'users' while another uses 'Users' - this would cause conflicts.
   104→
   105→We need to establish consistent patterns that all agents follow."
   106→
   107→**Show Options and Trade-offs:**
   108→"Common approaches for {{pattern_category}}:
   109→
   110→1. {{option_1}} - {{pros_and_cons}}
   111→2. {{option_2}} - {{pros_and_cons}}
   112→3. {{option_3}} - {{pros_and_cons}}
   113→
   114→Which approach makes the most sense for our project?"
   115→
   116→**Get User Decision:**
   117→"What's your preference for this pattern? (or discuss the trade-offs more)"
   118→
   119→### 3. Define Pattern Categories
   120→
   121→#### Naming Patterns
   122→
   123→**Database Naming:**
   124→
   125→- Table naming: users, Users, or user?
   126→- Column naming: user_id or userId?
   127→- Foreign key format: user_id or fk_user?
   128→- Index naming: idx_users_email or users_email_index?
   129→
   130→**API Naming:**
   131→
   132→- REST endpoint naming: /users or /user? Plural or singular?
   133→- Route parameter format: :id or {id}?
   134→- Query parameter naming: user_id or userId?
   135→- Header naming conventions: X-Custom-Header or Custom-Header?
   136→
   137→**Code Naming:**
   138→
   139→- Component naming: UserCard or user-card?
   140→- File naming: UserCard.tsx or user-card.tsx?
   141→- Function naming: getUserData or get_user_data?
   142→- Variable naming: userId or user_id?
   143→
   144→#### Structure Patterns
   145→
   146→**Project Organization:**
   147→
   148→- Where do tests live? **tests**/ or \*.test.ts co-located?
   149→- How are components organized? By feature or by type?
   150→- Where do shared utilities go?
   151→- How are services and repositories organized?
   152→
   153→**File Structure:**
   154→
   155→- Config file locations and naming
   156→- Static asset organization
   157→- Documentation placement
   158→- Environment file organization
   159→
   160→#### Format Patterns
   161→
   162→**API Formats:**
   163→
   164→- API response wrapper? {data: ..., error: ...} or direct response?
   165→- Error format? {message, code} or {error: {type, detail}}?
   166→- Date format in JSON? ISO strings or timestamps?
   167→- Success response structure?
   168→
   169→**Data Formats:**
   170→
   171→- JSON field naming: snake_case or camelCase?
   172→- Boolean representations: true/false or 1/0?
   173→- Null handling patterns
   174→- Array vs object for single items
   175→
   176→#### Communication Patterns
   177→
   178→**Event Systems:**
   179→
   180→- Event naming convention: user.created or UserCreated?
   181→- Event payload structure standards
   182→- Event versioning approach
   183→- Async event handling patterns
   184→
   185→**State Management:**
   186→
   187→- State update patterns: immutable updates or direct mutation?
   188→- Action naming conventions
   189→- Selector patterns
   190→- State organization principles
   191→
   192→#### Process Patterns
   193→
   194→**Error Handling:**
   195→
   196→- Global error handling approach
   197→- Error boundary patterns
   198→- User-facing error message format
   199→- Logging vs user error distinction
   200→
   201→**Loading States:**
   202→
   203→- Loading state naming conventions
   204→- Global vs local loading states
   205→- Loading state persistence
   206→- Loading UI patterns
   207→
   208→### 4. Generate Patterns Content
   209→
   210→Prepare the content to append to the document:
   211→
   212→#### Content Structure:
   213→
   214→```markdown
   215→## Implementation Patterns & Consistency Rules
   216→
   217→### Pattern Categories Defined
   218→
   219→**Critical Conflict Points Identified:**
   220→{{number_of_potential_conflicts}} areas where AI agents could make different choices
   221→
   222→### Naming Patterns
   223→
   224→**Database Naming Conventions:**
   225→{{database_naming_rules_with_examples}}
   226→
   227→**API Naming Conventions:**
   228→{{api_naming_rules_with_examples}}
   229→
   230→**Code Naming Conventions:**
   231→{{code_naming_rules_with_examples}}
   232→
   233→### Structure Patterns
   234→
   235→**Project Organization:**
   236→{{project_structure_rules_with_examples}}
   237→
   238→**File Structure Patterns:**
   239→{{file_organization_rules_with_examples}}
   240→
   241→### Format Patterns
   242→
   243→**API Response Formats:**
   244→{{api_response_structure_rules}}
   245→
   246→**Data Exchange Formats:**
   247→{{data_format_rules_with_examples}}
   248→
   249→### Communication Patterns
   250→
   251→**Event System Patterns:**
   252→{{event_naming_and_structure_rules}}
   253→
   254→**State Management Patterns:**
   255→{{state_update_and_organization_rules}}
   256→
   257→### Process Patterns
   258→
   259→**Error Handling Patterns:**
   260→{{consistent_error_handling_approaches}}
   261→
   262→**Loading State Patterns:**
   263→{{loading_state_management_rules}}
   264→
   265→### Enforcement Guidelines
   266→
   267→**All AI Agents MUST:**
   268→
   269→- {{mandatory_pattern_1}}
   270→- {{mandatory_pattern_2}}
   271→- {{mandatory_pattern_3}}
   272→
   273→**Pattern Enforcement:**
   274→
   275→- How to verify patterns are followed
   276→- Where to document pattern violations
   277→- Process for updating patterns
   278→
   279→### Pattern Examples
   280→
   281→**Good Examples:**
   282→{{concrete_examples_of_correct_pattern_usage}}
   283→
   284→**Anti-Patterns:**
   285→{{examples_of_what_to_avoid}}
   286→```
   287→
   288→### 5. Present Content and Menu
   289→
   290→Show the generated patterns content and present choices:
   291→
   292→"I've documented implementation patterns that will prevent conflicts between AI agents working on this project.
   293→
   294→**Here's what I'll add to the document:**
   295→
   296→[Show the complete markdown content from step 4]
   297→
   298→**What would you like to do?**
   299→[A] Advanced Elicitation - Explore additional consistency patterns
   300→[P] Party Mode - Review patterns from different implementation perspectives
   301→[C] Continue - Save these patterns and move to project structure"
   302→
   303→### 6. Handle Menu Selection
   304→
   305→#### If 'A' (Advanced Elicitation):
   306→
   307→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with current patterns
   308→- Process enhanced consistency rules that come back
   309→- Ask user: "Accept these additional pattern refinements? (y/n)"
   310→- If yes: Update content, then return to A/P/C menu
   311→- If no: Keep original content, then return to A/P/C menu
   312→
   313→#### If 'P' (Party Mode):
   314→
   315→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with implementation patterns context
   316→- Process collaborative insights about potential conflicts
   317→- Ask user: "Accept these changes to the implementation patterns? (y/n)"
   318→- If yes: Update content, then return to A/P/C menu
   319→- If no: Keep original content, then return to A/P/C menu
   320→
   321→#### If 'C' (Continue):
   322→
   323→- Append the final content to `{output_folder}/architecture.md`
   324→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5]`
   325→- Load `./step-06-structure.md`
   326→
   327→## APPEND TO DOCUMENT:
   328→
   329→When user selects 'C', append the content directly to the document using the structure from step 4.
   330→
   331→## SUCCESS METRICS:
   332→
   333→✅ All potential AI agent conflict points identified and addressed
   334→✅ Comprehensive patterns defined for naming, structure, and communication
   335→✅ Concrete examples provided for each pattern
   336→✅ Enforcement guidelines clearly documented
   337→✅ User collaborated on pattern decisions rather than receiving recommendations
   338→✅ A/P/C menu presented and handled correctly
   339→✅ Content properly appended to document when C selected
   340→
   341→## FAILURE MODES:
   342→
   343→❌ Missing potential conflict points that could cause agent conflicts
   344→❌ Being too prescriptive about implementation details instead of focusing on consistency
   345→❌ Not providing concrete examples for each pattern
   346→❌ Failing to address cross-cutting concerns like error handling
   347→❌ Not considering the chosen technology stack when defining patterns
   348→❌ Not presenting A/P/C menu after content generation
   349→
   350→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   351→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   352→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   353→
   354→## NEXT STEP:
   355→
   356→After user selects 'C' and content is saved to document, load `./step-06-structure.md` to define the complete project structure.
   357→
   358→Remember: Do NOT proceed to step-06 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   359→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
