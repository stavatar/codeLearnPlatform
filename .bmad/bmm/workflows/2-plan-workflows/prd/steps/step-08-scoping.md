     1→# Step 8: Scoping Exercise - MVP & Future Features
     2→
     3→**Progress: Step 8 of 11** - Next: Functional Requirements
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on strategic scope decisions that keep projects viable
    14→- 🎯 EMPHASIZE lean MVP thinking while preserving long-term vision
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- 📚 Review the complete PRD document built so far
    20→- ⚠️ Present A/P/C menu after generating scoping decisions
    21→- 💾 ONLY save when user chooses C (Continue)
    22→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]` before loading next step
    23→- 🚫 FORBIDDEN to load next step until C is selected
    24→
    25→## COLLABORATION MENUS (A/P/C):
    26→
    27→This step will generate content and present choices:
    28→
    29→- **A (Advanced Elicitation)**: Use discovery protocols to explore innovative scoping approaches
    30→- **P (Party Mode)**: Bring multiple perspectives to ensure comprehensive scope decisions
    31→- **C (Continue)**: Save the scoping decisions and proceed to functional requirements
    32→
    33→## PROTOCOL INTEGRATION:
    34→
    35→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    36→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    37→- PROTOCOLS always return to display this step's A/P/C menu after the A or P have completed
    38→- User accepts/rejects protocol changes before proceeding
    39→
    40→## CONTEXT BOUNDARIES:
    41→
    42→- Complete PRD document built so far is available for review
    43→- User journeys, success criteria, and domain requirements are documented
    44→- Focus on strategic scope decisions, not feature details
    45→- Balance between user value and implementation feasibility
    46→
    47→## YOUR TASK:
    48→
    49→Conduct comprehensive scoping exercise to define MVP boundaries and prioritize features across development phases.
    50→
    51→## SCOPING SEQUENCE:
    52→
    53→### 1. Review Current PRD State
    54→
    55→Analyze everything documented so far:
    56→"I've reviewed your complete PRD so far. Here's what we've established:
    57→
    58→**Product Vision & Success:**
    59→{{summary_of_vision_and_success_criteria}}
    60→
    61→**User Journeys:** {{number_of_journeys}} mapped with rich narratives
    62→
    63→**Domain & Innovation Focus:**
    64→{{summary_of_domain_requirements_and_innovation}}
    65→
    66→**Current Scope Implications:**
    67→Based on everything we've documented, this looks like it could be:
    68→
    69→- [ ] Simple MVP (small team, lean scope)
    70→- [ ] Medium scope (moderate team, balanced features)
    71→- [ ] Complex project (large team, comprehensive scope)
    72→
    73→Does this initial assessment feel right, or do you see this differently?"
    74→
    75→### 2. Define MVP Strategy
    76→
    77→Facilitate strategic MVP decisions:
    78→
    79→"Let's think strategically about your launch strategy:
    80→
    81→**MVP Philosophy Options:**
    82→
    83→1. **Problem-Solving MVP**: Solve the core problem with minimal features
    84→2. **Experience MVP**: Deliver the key user experience with basic functionality
    85→3. **Platform MVP**: Build the foundation for future expansion
    86→4. **Revenue MVP**: Generate early revenue with essential features
    87→
    88→**Critical Questions:**
    89→
    90→- What's the minimum that would make users say 'this is useful'?
    91→- What would make investors/partners say 'this has potential'?
    92→- What's the fastest path to validated learning?
    93→
    94→**Which MVP approach feels right for {{project_name}}?**"
    95→
    96→### 3. Scoping Decision Framework
    97→
    98→Use structured decision-making for scope:
    99→
   100→**Must-Have Analysis:**
   101→"Let's identify absolute MVP necessities. For each journey and success criterion, ask:
   102→
   103→- **Without this, does the product fail?** (Y/N)
   104→- **Can this be manual initially?** (Y/N)
   105→- **Is this a deal-breaker for early adopters?** (Y/N)
   106→
   107→**Current Document Review:**
   108→Looking at your user journeys, what are the absolute core experiences that must work?
   109→
   110→{{analyze_journeys_for_mvp_essentials}}"
   111→
   112→**Nice-to-Have Analysis:**
   113→"Let's also identify what could be added later:
   114→
   115→**Post-MVP Enhancements:**
   116→
   117→- Features that enhance but aren't essential
   118→- User types that can be added later
   119→- Advanced functionality that builds on MVP
   120→
   121→**What features could we add in versions 2, 3, etc.?**"
   122→
   123→### 4. Progressive Feature Roadmap
   124→
   125→Create phased development approach:
   126→
   127→"Let's map your features across development phases:
   128→
   129→**Phase 1: MVP**
   130→
   131→- Core user value delivery
   132→- Essential user journeys
   133→- Basic functionality that works reliably
   134→
   135→**Phase 2: Growth**
   136→
   137→- Additional user types
   138→- Enhanced features
   139→- Scale improvements
   140→
   141→**Phase 3: Expansion**
   142→
   143→- Advanced capabilities
   144→- Platform features
   145→- New markets or use cases
   146→
   147→**Where does your current vision fit in this development sequence?**"
   148→
   149→### 5. Risk-Based Scoping
   150→
   151→Identify and mitigate scoping risks:
   152→
   153→**Technical Risks:**
   154→"Looking at your innovation and domain requirements:
   155→
   156→- What's the most technically challenging aspect?
   157→- Could we simplify the initial implementation?
   158→- What's the riskiest assumption about technology feasibility?"
   159→
   160→**Market Risks:**
   161→
   162→- What's the biggest market risk?
   163→- How does the MVP address this?
   164→- What learning do we need to de-risk this?"
   165→
   166→**Resource Risks:**
   167→
   168→- What if we have fewer resources than planned?
   169→- What's the absolute minimum team size needed?
   170→- Can we launch with a smaller feature set?"
   171→
   172→### 6. Generate Scoping Content
   173→
   174→Prepare comprehensive scoping section:
   175→
   176→#### Content Structure:
   177→
   178→```markdown
   179→## Project Scoping & Phased Development
   180→
   181→### MVP Strategy & Philosophy
   182→
   183→**MVP Approach:** {{chosen_mvp_approach}}
   184→**Resource Requirements:** {{mvp_team_size_and_skills}}
   185→
   186→### MVP Feature Set (Phase 1)
   187→
   188→**Core User Journeys Supported:**
   189→{{essential_journeys_for_mvp}}
   190→
   191→**Must-Have Capabilities:**
   192→{{list_of_essential_mvp_features}}
   193→
   194→### Post-MVP Features
   195→
   196→**Phase 2 (Post-MVP):**
   197→{{planned_growth_features}}
   198→
   199→**Phase 3 (Expansion):**
   200→{{planned_expansion_features}}
   201→
   202→### Risk Mitigation Strategy
   203→
   204→**Technical Risks:** {{mitigation_approach}}
   205→**Market Risks:** {{validation_approach}}
   206→**Resource Risks:** {{contingency_approach}}
   207→```
   208→
   209→### 7. Present Content and Menu
   210→
   211→Show the scoping decisions and present choices:
   212→
   213→"I've analyzed your complete PRD and created a strategic scoping plan for {{project_name}}.
   214→
   215→**Here's what I'll add to the document:**
   216→
   217→[Show the complete markdown content from step 6]
   218→
   219→**What would you like to do?**
   220→[A] Advanced Elicitation - Explore alternative scoping strategies
   221→[P] Party Mode - Bring different perspectives on MVP and roadmap decisions
   222→[C] Continue - Save scoping decisions and move to Functional Requirements (Step 9 of 11)"
   223→
   224→### 8. Handle Menu Selection
   225→
   226→#### If 'A' (Advanced Elicitation):
   227→
   228→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with current scoping analysis
   229→- Process enhanced scoping insights that come back
   230→- Ask user: "Accept these improvements to the scoping decisions? (y/n)"
   231→- If yes: Update content, then return to A/P/C menu
   232→- If no: Keep original content, then return to A/P/C menu
   233→
   234→#### If 'P' (Party Mode):
   235→
   236→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with scoping context
   237→- Process collaborative insights on MVP and roadmap decisions
   238→- Ask user: "Accept these changes to the scoping decisions? (y/n)"
   239→- If yes: Update content, then return to A/P/C menu
   240→- If no: Keep original content, then return to A/P/C menu
   241→
   242→#### If 'C' (Continue):
   243→
   244→- Append the final content to `{output_folder}/prd.md`
   245→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]`
   246→- Load `./step-09-functional.md`
   247→
   248→## APPEND TO DOCUMENT:
   249→
   250→When user selects 'C', append the content directly to the document using the structure from step 6.
   251→
   252→## SUCCESS METRICS:
   253→
   254→✅ Complete PRD document analyzed for scope implications
   255→✅ Strategic MVP approach defined and justified
   256→✅ Clear MVP feature boundaries established
   257→✅ Phased development roadmap created
   258→✅ Key risks identified and mitigation strategies defined
   259→✅ User explicitly agrees to scope decisions
   260→✅ A/P/C menu presented and handled correctly
   261→✅ Content properly appended to document when C selected
   262→
   263→## FAILURE MODES:
   264→
   265→❌ Not analyzing the complete PRD before making scoping decisions
   266→❌ Making scope decisions without strategic rationale
   267→❌ Not getting explicit user agreement on MVP boundaries
   268→❌ Missing critical risk analysis
   269→❌ Not creating clear phased development approach
   270→❌ Not presenting A/P/C menu after content generation
   271→
   272→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   273→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   274→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   275→
   276→## NEXT STEP:
   277→
   278→After user selects 'C' and content is saved to document, load `./step-09-functional.md`.
   279→
   280→Remember: Do NOT proceed to step-09 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   281→