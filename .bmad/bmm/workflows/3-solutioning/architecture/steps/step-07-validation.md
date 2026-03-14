     1→# Step 7: Architecture Validation & Completion
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on validating architectural coherence and completeness
    12→- ✅ VALIDATE all requirements are covered by architectural decisions
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- ✅ Run comprehensive validation checks on the complete architecture
    19→- ⚠️ Present A/P/C menu after generating validation results
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to address complex architectural issues found during validation
    29→- **P (Party Mode)**: Bring multiple perspectives to resolve validation concerns
    30→- **C (Continue)**: Save the validation results and complete the architecture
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
    41→- Complete architecture document with all sections is available
    42→- All architectural decisions, patterns, and structure are defined
    43→- Focus on validation, gap analysis, and coherence checking
    44→- Prepare for handoff to implementation phase
    45→
    46→## YOUR TASK:
    47→
    48→Validate the complete architecture for coherence, completeness, and readiness to guide AI agents through consistent implementation.
    49→
    50→## VALIDATION SEQUENCE:
    51→
    52→### 1. Coherence Validation
    53→
    54→Check that all architectural decisions work together:
    55→
    56→**Decision Compatibility:**
    57→
    58→- Do all technology choices work together without conflicts?
    59→- Are all versions compatible with each other?
    60→- Do patterns align with technology choices?
    61→- Are there any contradictory decisions?
    62→
    63→**Pattern Consistency:**
    64→
    65→- Do implementation patterns support the architectural decisions?
    66→- Are naming conventions consistent across all areas?
    67→- Do structure patterns align with technology stack?
    68→- Are communication patterns coherent?
    69→
    70→**Structure Alignment:**
    71→
    72→- Does the project structure support all architectural decisions?
    73→- Are boundaries properly defined and respected?
    74→- Does the structure enable the chosen patterns?
    75→- Are integration points properly structured?
    76→
    77→### 2. Requirements Coverage Validation
    78→
    79→Verify all project requirements are architecturally supported:
    80→
    81→**From Epics (if available):**
    82→
    83→- Does every epic have architectural support?
    84→- Are all user stories implementable with these decisions?
    85→- Are cross-epic dependencies handled architecturally?
    86→- Are there any gaps in epic coverage?
    87→
    88→**From FR Categories (if no epics):**
    89→
    90→- Does every functional requirement have architectural support?
    91→- Are all FR categories fully covered by architectural decisions?
    92→- Are cross-cutting FRs properly addressed?
    93→- Are there any missing architectural capabilities?
    94→
    95→**Non-Functional Requirements:**
    96→
    97→- Are performance requirements addressed architecturally?
    98→- Are security requirements fully covered?
    99→- Are scalability considerations properly handled?
   100→- Are compliance requirements architecturally supported?
   101→
   102→### 3. Implementation Readiness Validation
   103→
   104→Assess if AI agents can implement consistently:
   105→
   106→**Decision Completeness:**
   107→
   108→- Are all critical decisions documented with versions?
   109→- Are implementation patterns comprehensive enough?
   110→- Are consistency rules clear and enforceable?
   111→- Are examples provided for all major patterns?
   112→
   113→**Structure Completeness:**
   114→
   115→- Is the project structure complete and specific?
   116→- Are all files and directories defined?
   117→- Are integration points clearly specified?
   118→- Are component boundaries well-defined?
   119→
   120→**Pattern Completeness:**
   121→
   122→- Are all potential conflict points addressed?
   123→- Are naming conventions comprehensive?
   124→- Are communication patterns fully specified?
   125→- Are process patterns (error handling, etc.) complete?
   126→
   127→### 4. Gap Analysis
   128→
   129→Identify and document any missing elements:
   130→
   131→**Critical Gaps:**
   132→
   133→- Missing architectural decisions that block implementation
   134→- Incomplete patterns that could cause conflicts
   135→- Missing structural elements needed for development
   136→- Undefined integration points
   137→
   138→**Important Gaps:**
   139→
   140→- Areas that need more detailed specification
   141→- Patterns that could be more comprehensive
   142→- Documentation that would help implementation
   143→- Examples that would clarify complex decisions
   144→
   145→**Nice-to-Have Gaps:**
   146→
   147→- Additional patterns that would be helpful
   148→- Supplementary documentation
   149→- Tooling recommendations
   150→- Development workflow optimizations
   151→
   152→### 5. Address Validation Issues
   153→
   154→For any issues found, facilitate resolution:
   155→
   156→**Critical Issues:**
   157→"I found some issues that need to be addressed before implementation:
   158→
   159→{{critical_issue_description}}
   160→
   161→These could cause implementation problems. How would you like to resolve this?"
   162→
   163→**Important Issues:**
   164→"I noticed a few areas that could be improved:
   165→
   166→{{important_issue_description}}
   167→
   168→These aren't blocking, but addressing them would make implementation smoother. Should we work on these?"
   169→
   170→**Minor Issues:**
   171→"Here are some minor suggestions for improvement:
   172→
   173→{{minor_issue_description}}
   174→
   175→These are optional refinements. Would you like to address any of these?"
   176→
   177→### 6. Generate Validation Content
   178→
   179→Prepare the content to append to the document:
   180→
   181→#### Content Structure:
   182→
   183→```markdown
   184→## Architecture Validation Results
   185→
   186→### Coherence Validation ✅
   187→
   188→**Decision Compatibility:**
   189→{{assessment_of_how_all_decisions_work_together}}
   190→
   191→**Pattern Consistency:**
   192→{{verification_that_patterns_support_decisions}}
   193→
   194→**Structure Alignment:**
   195→{{confirmation_that_structure_supports_architecture}}
   196→
   197→### Requirements Coverage Validation ✅
   198→
   199→**Epic/Feature Coverage:**
   200→{{verification_that_all_epics_or_features_are_supported}}
   201→
   202→**Functional Requirements Coverage:**
   203→{{confirmation_that_all_FRs_are_architecturally_supported}}
   204→
   205→**Non-Functional Requirements Coverage:**
   206→{{verification_that_NFRs_are_addressed}}
   207→
   208→### Implementation Readiness Validation ✅
   209→
   210→**Decision Completeness:**
   211→{{assessment_of_decision_documentation_completeness}}
   212→
   213→**Structure Completeness:**
   214→{{evaluation_of_project_structure_completeness}}
   215→
   216→**Pattern Completeness:**
   217→{{verification_of_implementation_patterns_completeness}}
   218→
   219→### Gap Analysis Results
   220→
   221→{{gap_analysis_findings_with_priority_levels}}
   222→
   223→### Validation Issues Addressed
   224→
   225→{{description_of_any_issues_found_and_resolutions}}
   226→
   227→### Architecture Completeness Checklist
   228→
   229→**✅ Requirements Analysis**
   230→
   231→- [x] Project context thoroughly analyzed
   232→- [x] Scale and complexity assessed
   233→- [x] Technical constraints identified
   234→- [x] Cross-cutting concerns mapped
   235→
   236→**✅ Architectural Decisions**
   237→
   238→- [x] Critical decisions documented with versions
   239→- [x] Technology stack fully specified
   240→- [x] Integration patterns defined
   241→- [x] Performance considerations addressed
   242→
   243→**✅ Implementation Patterns**
   244→
   245→- [x] Naming conventions established
   246→- [x] Structure patterns defined
   247→- [x] Communication patterns specified
   248→- [x] Process patterns documented
   249→
   250→**✅ Project Structure**
   251→
   252→- [x] Complete directory structure defined
   253→- [x] Component boundaries established
   254→- [x] Integration points mapped
   255→- [x] Requirements to structure mapping complete
   256→
   257→### Architecture Readiness Assessment
   258→
   259→**Overall Status:** READY FOR IMPLEMENTATION
   260→
   261→**Confidence Level:** {{high/medium/low}} based on validation results
   262→
   263→**Key Strengths:**
   264→{{list_of_architecture_strengths}}
   265→
   266→**Areas for Future Enhancement:**
   267→{{areas_that_could_be_improved_later}}
   268→
   269→### Implementation Handoff
   270→
   271→**AI Agent Guidelines:**
   272→
   273→- Follow all architectural decisions exactly as documented
   274→- Use implementation patterns consistently across all components
   275→- Respect project structure and boundaries
   276→- Refer to this document for all architectural questions
   277→
   278→**First Implementation Priority:**
   279→{{starter_template_command_or_first_architectural_step}}
   280→```
   281→
   282→### 7. Present Content and Menu
   283→
   284→Show the validation results and present choices:
   285→
   286→"I've completed a comprehensive validation of your architecture.
   287→
   288→**Validation Summary:**
   289→
   290→- ✅ Coherence: All decisions work together
   291→- ✅ Coverage: All requirements are supported
   292→- ✅ Readiness: AI agents can implement consistently
   293→
   294→**Here's what I'll add to complete the architecture document:**
   295→
   296→[Show the complete markdown content from step 6]
   297→
   298→**What would you like to do?**
   299→[A] Advanced Elicitation - Address any complex architectural concerns
   300→[P] Party Mode - Review validation from different implementation perspectives
   301→[C] Continue - Complete the architecture and finish workflow"
   302→
   303→### 8. Handle Menu Selection
   304→
   305→#### If 'A' (Advanced Elicitation):
   306→
   307→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with validation issues
   308→- Process enhanced solutions for complex concerns
   309→- Ask user: "Accept these architectural improvements? (y/n)"
   310→- If yes: Update content, then return to A/P/C menu
   311→- If no: Keep original content, then return to A/P/C menu
   312→
   313→#### If 'P' (Party Mode):
   314→
   315→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with validation context
   316→- Process collaborative insights on implementation readiness
   317→- Ask user: "Accept these changes to the validation results? (y/n)"
   318→- If yes: Update content, then return to A/P/C menu
   319→- If no: Keep original content, then return to A/P/C menu
   320→
   321→#### If 'C' (Continue):
   322→
   323→- Append the final content to `{output_folder}/architecture.md`
   324→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7]`
   325→- Load `./step-08-complete.md`
   326→
   327→## APPEND TO DOCUMENT:
   328→
   329→When user selects 'C', append the content directly to the document using the structure from step 6.
   330→
   331→## SUCCESS METRICS:
   332→
   333→✅ All architectural decisions validated for coherence
   334→✅ Complete requirements coverage verified
   335→✅ Implementation readiness confirmed
   336→✅ All gaps identified and addressed
   337→✅ Comprehensive validation checklist completed
   338→✅ A/P/C menu presented and handled correctly
   339→✅ Content properly appended to document when C selected
   340→
   341→## FAILURE MODES:
   342→
   343→❌ Skipping validation of decision compatibility
   344→❌ Not verifying all requirements are architecturally supported
   345→❌ Missing potential implementation conflicts
   346→❌ Not addressing gaps found during validation
   347→❌ Providing incomplete validation checklist
   348→❌ Not presenting A/P/C menu after content generation
   349→
   350→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   351→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   352→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   353→
   354→## NEXT STEP:
   355→
   356→After user selects 'C' and content is saved to document, load `./step-08-complete.md` to complete the workflow and provide implementation guidance.
   357→
   358→Remember: Do NOT proceed to step-08 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   359→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
