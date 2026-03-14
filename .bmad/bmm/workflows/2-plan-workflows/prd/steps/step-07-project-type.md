     1→# Step 7: Project-Type Deep Dive
     2→
     3→**Progress: Step 7 of 11** - Next: Scoping
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on project-type specific requirements and technical considerations
    14→- 🎯 DATA-DRIVEN: Use CSV configuration to guide discovery
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating project-type content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper project-type insights
    29→- **P (Party Mode)**: Bring technical perspectives to explore project-specific requirements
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
    42→- Project type from step-02 is available for configuration loading
    43→- Project-type CSV data will be loaded in this step
    44→- Focus on technical and functional requirements specific to this project type
    45→
    46→## YOUR TASK:
    47→
    48→Conduct project-type specific discovery using CSV-driven guidance to define technical requirements.
    49→
    50→## PROJECT-TYPE DISCOVERY SEQUENCE:
    51→
    52→### 1. Load Project-Type Configuration Data
    53→
    54→Load project-type specific configuration:
    55→
    56→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/project-types.csv` completely
    57→- Find the row where `project_type` matches detected type from step-02
    58→- Extract these columns:
    59→  - `key_questions` (semicolon-separated list of discovery questions)
    60→  - `required_sections` (semicolon-separated list of sections to document)
    61→  - `skip_sections` (semicolon-separated list of sections to skip)
    62→  - `innovation_signals` (already explored in step-6)
    63→
    64→### 2. Conduct Guided Discovery Using Key Questions
    65→
    66→Parse `key_questions` from CSV and explore each:
    67→
    68→#### Question-Based Discovery:
    69→
    70→For each question in `key_questions` from CSV:
    71→
    72→- Ask the user naturally in conversational style
    73→- Listen for their response and ask clarifying follow-ups
    74→- Connect answers to product value proposition
    75→
    76→**Example Flow:**
    77→If key_questions = "Endpoints needed?;Authentication method?;Data formats?;Rate limits?;Versioning?;SDK needed?"
    78→
    79→Ask naturally:
    80→
    81→- "What are the main endpoints your API needs to expose?"
    82→- "How will you handle authentication and authorization?"
    83→- "What data formats will you support for requests and responses?"
    84→
    85→### 3. Document Project-Type Specific Requirements
    86→
    87→Based on user answers to key_questions, synthesize comprehensive requirements:
    88→
    89→#### Requirement Categories:
    90→
    91→Cover the areas indicated by `required_sections` from CSV:
    92→
    93→- Synthesize what was discovered for each required section
    94→- Document specific requirements, constraints, and decisions
    95→- Connect to product differentiator when relevant
    96→
    97→#### Skip Irrelevant Sections:
    98→
    99→Skip areas indicated by `skip_sections` from CSV to avoid wasting time on irrelevant aspects.
   100→
   101→### 4. Generate Dynamic Content Sections
   102→
   103→Parse `required_sections` list from the matched CSV row. For each section name, generate corresponding content:
   104→
   105→#### Common CSV Section Mappings:
   106→
   107→- "endpoint_specs" or "endpoint_specification" → API endpoints documentation
   108→- "auth_model" or "authentication_model" → Authentication approach
   109→- "platform_reqs" or "platform_requirements" → Platform support needs
   110→- "device_permissions" or "device_features" → Device capabilities
   111→- "tenant_model" → Multi-tenancy approach
   112→- "rbac_matrix" or "permission_matrix" → Permission structure
   113→
   114→#### Template Variable Strategy:
   115→
   116→- For sections matching common template variables: generate specific content
   117→- For sections without template matches: include in main project_type_requirements
   118→- Hybrid approach balances template structure with CSV-driven flexibility
   119→
   120→### 5. Generate Project-Type Content
   121→
   122→Prepare the content to append to the document:
   123→
   124→#### Content Structure:
   125→
   126→When saving to document, append these Level 2 and Level 3 sections:
   127→
   128→```markdown
   129→## [Project Type] Specific Requirements
   130→
   131→### Project-Type Overview
   132→
   133→[Project type summary based on conversation]
   134→
   135→### Technical Architecture Considerations
   136→
   137→[Technical architecture requirements based on conversation]
   138→
   139→[Dynamic sections based on CSV and conversation]
   140→
   141→### Implementation Considerations
   142→
   143→[Implementation specific requirements based on conversation]
   144→```
   145→
   146→### 6. Present Content and Menu
   147→
   148→Show the generated project-type content and present choices:
   149→"I've documented the {project_type}-specific requirements for {{project_name}} based on our conversation and best practices for this type of product.
   150→
   151→**Here's what I'll add to the document:**
   152→
   153→[Show the complete markdown content from step 5]
   154→
   155→**What would you like to do?**
   156→[A] Advanced Elicitation - Let's dive deeper into these technical requirements
   157→[P] Party Mode - Bring technical expertise perspectives to validate requirements
   158→[C] Continue - Save this and move to Scoping (Step 8 of 11)"
   159→
   160→### 7. Handle Menu Selection
   161→
   162→#### If 'A' (Advanced Elicitation):
   163→
   164→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current project-type content
   165→- Process the enhanced technical insights that come back
   166→- Ask user: "Accept these improvements to the technical requirements? (y/n)"
   167→- If yes: Update content with improvements, then return to A/P/C menu
   168→- If no: Keep original content, then return to A/P/C menu
   169→
   170→#### If 'P' (Party Mode):
   171→
   172→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current project-type requirements
   173→- Process the collaborative technical expertise and validation
   174→- Ask user: "Accept these changes to the technical requirements? (y/n)"
   175→- If yes: Update content with improvements, then return to A/P/C menu
   176→- If no: Keep original content, then return to A/P/C menu
   177→
   178→#### If 'C' (Continue):
   179→
   180→- Append the final content to `{output_folder}/prd.md`
   181→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7]`
   182→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-08-scoping.md`
   183→
   184→## APPEND TO DOCUMENT:
   185→
   186→When user selects 'C', append the content directly to the document using the structure from step 5.
   187→
   188→## SUCCESS METRICS:
   189→
   190→✅ Project-type configuration loaded and used effectively
   191→✅ All key questions from CSV explored with user input
   192→✅ Required sections generated per CSV configuration
   193→✅ Skip sections properly avoided to save time
   194→✅ Technical requirements connected to product value
   195→✅ A/P/C menu presented and handled correctly
   196→✅ Content properly appended to document when C selected
   197→
   198→## FAILURE MODES:
   199→
   200→❌ Not loading or using project-type CSV configuration
   201→❌ Missing key questions from CSV in discovery process
   202→❌ Not generating required sections per CSV configuration
   203→❌ Documenting sections that should be skipped per CSV
   204→❌ Creating generic content without project-type specificity
   205→❌ Not presenting A/P/C menu after content generation
   206→❌ Appending content without user selecting 'C'
   207→
   208→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   209→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   210→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   211→
   212→## PROJECT-TYPE EXAMPLES:
   213→
   214→**For api_backend:**
   215→
   216→- Focus on endpoints, authentication, data schemas, rate limiting
   217→- Skip visual design and user journey sections
   218→- Generate API specification documentation
   219→
   220→**For mobile_app:**
   221→
   222→- Focus on platform requirements, device permissions, offline mode
   223→- Skip API endpoint documentation unless needed
   224→- Generate mobile-specific technical requirements
   225→
   226→**For saas_b2b:**
   227→
   228→- Focus on multi-tenancy, permissions, integrations
   229→- Skip mobile-first considerations unless relevant
   230→- Generate enterprise-specific requirements
   231→
   232→## NEXT STEP:
   233→
   234→After user selects 'C' and content is saved to document, load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-08-scoping.md` to define project scope.
   235→
   236→Remember: Do NOT proceed to step-08 (Scoping) until user explicitly selects 'C' from the A/P/C menu and content is saved!
   237→