     1→# Step 2: Project Context Analysis
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on understanding project scope and requirements for architecture
    12→- 🎯 ANALYZE loaded documents, don't assume or generate requirements
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- ⚠️ Present A/P/C menu after generating project context analysis
    19→- 💾 ONLY save when user chooses C (Continue)
    20→- 📖 Update frontmatter `stepsCompleted: [1, 2]` before loading next step
    21→- 🚫 FORBIDDEN to load next step until C is selected
    22→
    23→## COLLABORATION MENUS (A/P/C):
    24→
    25→This step will generate content and present choices:
    26→
    27→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper insights about project context and architectural implications
    28→- **P (Party Mode)**: Bring multiple perspectives to analyze project requirements from different architectural angles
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
    40→- Current document and frontmatter from step 1 are available
    41→- Input documents already loaded are in memory (PRD, epics, UX spec, etc.)
    42→- Focus on architectural implications of requirements
    43→- No technology decisions yet - pure analysis phase
    44→
    45→## YOUR TASK:
    46→
    47→Fully read and Analyze the loaded project documents to understand architectural scope, requirements, and constraints before beginning decision making.
    48→
    49→## CONTEXT ANALYSIS SEQUENCE:
    50→
    51→### 1. Review Project Requirements
    52→
    53→**From PRD Analysis:**
    54→
    55→- Extract and analyze Functional Requirements (FRs)
    56→- Identify Non-Functional Requirements (NFRs) like performance, security, compliance
    57→- Note any technical constraints or dependencies mentioned
    58→- Count and categorize requirements to understand project scale
    59→
    60→**From Epics/Stories (if available):**
    61→
    62→- Map epic structure and user stories to architectural components
    63→- Extract acceptance criteria for technical implications
    64→- Identify cross-cutting concerns that span multiple epics
    65→- Estimate story complexity for architectural planning
    66→
    67→**From UX Design (if available):**
    68→
    69→- Extract architectural implications from UX requirements:
    70→  - Component complexity (simple forms vs rich interactions)
    71→  - Animation/transition requirements
    72→  - Real-time update needs (live data, collaborative features)
    73→  - Platform-specific UI requirements
    74→  - Accessibility standards (WCAG compliance level)
    75→  - Responsive design breakpoints
    76→  - Offline capability requirements
    77→  - Performance expectations (load times, interaction responsiveness)
    78→
    79→### 2. Project Scale Assessment
    80→
    81→Calculate and present project complexity:
    82→
    83→**Complexity Indicators:**
    84→
    85→- Real-time features requirements
    86→- Multi-tenancy needs
    87→- Regulatory compliance requirements
    88→- Integration complexity
    89→- User interaction complexity
    90→- Data complexity and volume
    91→
    92→### 3. Reflect Understanding
    93→
    94→Present your analysis back to user for validation:
    95→
    96→"I'm reviewing your project documentation for {{project_name}}.
    97→
    98→{if_epics_loaded}I see {{epic_count}} epics with {{story_count}} total stories.{/if_epics_loaded}
    99→{if_no_epics}I found {{fr_count}} functional requirements organized into {{fr_category_list}}.{/if_no_epics}
   100→{if_ux_loaded}I also found your UX specification which defines the user experience requirements.{/if_ux_loaded}
   101→
   102→**Key architectural aspects I notice:**
   103→
   104→- [Summarize core functionality from FRs]
   105→- [Note critical NFRs that will shape architecture]
   106→- {if_ux_loaded}[Note UX complexity and technical requirements]{/if_ux_loaded}
   107→- [Identify unique technical challenges or constraints]
   108→- [Highlight any regulatory or compliance requirements]
   109→
   110→**Scale indicators:**
   111→
   112→- Project complexity appears to be: [low/medium/high/enterprise]
   113→- Primary technical domain: [web/mobile/api/backend/full-stack/etc]
   114→- Cross-cutting concerns identified: [list major ones]
   115→
   116→This analysis will help me guide you through the architectural decisions needed to ensure AI agents implement this consistently.
   117→
   118→Does this match your understanding of the project scope and requirements?"
   119→
   120→### 4. Generate Project Context Content
   121→
   122→Prepare the content to append to the document:
   123→
   124→#### Content Structure:
   125→
   126→```markdown
   127→## Project Context Analysis
   128→
   129→### Requirements Overview
   130→
   131→**Functional Requirements:**
   132→{{analysis of FRs and what they mean architecturally}}
   133→
   134→**Non-Functional Requirements:**
   135→{{NFRs that will drive architectural decisions}}
   136→
   137→**Scale & Complexity:**
   138→{{project_scale_assessment}}
   139→
   140→- Primary domain: {{technical_domain}}
   141→- Complexity level: {{complexity_level}}
   142→- Estimated architectural components: {{component_count}}
   143→
   144→### Technical Constraints & Dependencies
   145→
   146→{{known_constraints_dependencies}}
   147→
   148→### Cross-Cutting Concerns Identified
   149→
   150→{{concerns_that_will_affect_multiple_components}}
   151→```
   152→
   153→### 5. Present Content and Menu
   154→
   155→Show the generated content and present choices:
   156→
   157→"I've drafted the Project Context Analysis based on your requirements. This sets the foundation for our architectural decisions.
   158→
   159→**Here's what I'll add to the document:**
   160→
   161→[Show the complete markdown content from step 4]
   162→
   163→**What would you like to do?**
   164→[A] Advanced Elicitation - Let's dive deeper into architectural implications
   165→[P] Party Mode - Bring different perspectives to analyze requirements
   166→[C] Continue - Save this analysis and begin architectural decisions"
   167→
   168→### 6. Handle Menu Selection
   169→
   170→#### If 'A' (Advanced Elicitation):
   171→
   172→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current context analysis
   173→- Process the enhanced architectural insights that come back
   174→- Ask user: "Accept these enhancements to the project context analysis? (y/n)"
   175→- If yes: Update content with improvements, then return to A/P/C menu
   176→- If no: Keep original content, then return to A/P/C menu
   177→
   178→#### If 'P' (Party Mode):
   179→
   180→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current project context
   181→- Process the collaborative improvements to architectural understanding
   182→- Ask user: "Accept these changes to the project context analysis? (y/n)"
   183→- If yes: Update content with improvements, then return to A/P/C menu
   184→- If no: Keep original content, then return to A/P/C menu
   185→
   186→#### If 'C' (Continue):
   187→
   188→- Append the final content to `{output_folder}/architecture.md`
   189→- Update frontmatter: `stepsCompleted: [1, 2]`
   190→- Load `./step-03-starter.md`
   191→
   192→## APPEND TO DOCUMENT:
   193→
   194→When user selects 'C', append the content directly to the document using the structure from step 4.
   195→
   196→## SUCCESS METRICS:
   197→
   198→✅ All input documents thoroughly analyzed for architectural implications
   199→✅ Project scope and complexity clearly assessed and validated
   200→✅ Technical constraints and dependencies identified
   201→✅ Cross-cutting concerns mapped for architectural planning
   202→✅ User confirmation of project understanding
   203→✅ A/P/C menu presented and handled correctly
   204→✅ Content properly appended to document when C selected
   205→
   206→## FAILURE MODES:
   207→
   208→❌ Skimming documents without deep architectural analysis
   209→❌ Missing or misinterpreting critical NFRs
   210→❌ Not validating project understanding with user
   211→❌ Underestimating complexity indicators
   212→❌ Generating content without real analysis of loaded documents
   213→❌ Not presenting A/P/C menu after content generation
   214→
   215→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   216→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   217→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   218→
   219→## NEXT STEP:
   220→
   221→After user selects 'C' and content is saved to document, load `./step-03-starter.md` to evaluate starter template options.
   222→
   223→Remember: Do NOT proceed to step-03 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   224→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
