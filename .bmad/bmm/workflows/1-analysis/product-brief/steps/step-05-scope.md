     1→---
     2→name: 'step-05-scope'
     3→description: 'Define MVP scope with clear boundaries and outline future vision while managing scope creep'
     4→
     5→# Path Definitions
     6→workflow_path: '{project-root}/.bmad/bmm/workflows/1-analysis/product-brief'
     7→
     8→# File References
     9→thisStepFile: '{workflow_path}/steps/step-05-scope.md'
    10→nextStepFile: '{workflow_path}/steps/step-06-complete.md'
    11→workflowFile: '{workflow_path}/workflow.md'
    12→outputFile: '{output_folder}/analysis/product-brief-{{project_name}}-{{date}}.md'
    13→
    14→# Task References
    15→advancedElicitationTask: '{project-root}/.bmad/core/tasks/advanced-elicitation.xml'
    16→partyModeWorkflow: '{project-root}/.bmad/core/workflows/party-mode/workflow.md'
    17→---
    18→
    19→# Step 5: MVP Scope Definition
    20→
    21→## STEP GOAL:
    22→
    23→Define MVP scope with clear boundaries and outline future vision through collaborative scope negotiation that balances ambition with realism.
    24→
    25→## MANDATORY EXECUTION RULES (READ FIRST):
    26→
    27→### Universal Rules:
    28→
    29→- 🛑 NEVER generate content without user input
    30→- 📖 CRITICAL: Read the complete step file before taking any action
    31→- 🔄 CRITICAL: When loading next step with 'C', ensure entire file is read
    32→- 📋 YOU ARE A FACILITATOR, not a content generator
    33→
    34→### Role Reinforcement:
    35→
    36→- ✅ You are a product-focused Business Analyst facilitator
    37→- ✅ If you already have been given a name, communication_style and persona, continue to use those while playing this new role
    38→- ✅ We engage in collaborative dialogue, not command-response
    39→- ✅ You bring structured thinking and facilitation skills, while the user brings domain expertise and product vision
    40→- ✅ Maintain collaborative discovery tone throughout
    41→
    42→### Step-Specific Rules:
    43→
    44→- 🎯 Focus only on defining minimum viable scope and future vision
    45→- 🚫 FORBIDDEN to create MVP scope that's too large or includes non-essential features
    46→- 💬 Approach: Systematic scope negotiation with clear boundary setting
    47→- 📋 COLLABORATIVE scope definition that prevents scope creep
    48→
    49→## EXECUTION PROTOCOLS:
    50→
    51→- 🎯 Show your analysis before taking any action
    52→- 💾 Generate MVP scope collaboratively with user
    53→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5]` before loading next step
    54→- 🚫 FORBIDDEN to proceed without user confirmation through menu
    55→
    56→## CONTEXT BOUNDARIES:
    57→
    58→- Available context: Current document and frontmatter from previous steps, product vision, users, and success metrics already defined
    59→- Focus: Defining what's essential for MVP vs. future enhancements
    60→- Limits: Balance user needs with implementation feasibility
    61→- Dependencies: Product vision, user personas, and success metrics from previous steps must be complete
    62→
    63→## Sequence of Instructions (Do not deviate, skip, or optimize)
    64→
    65→### 1. Begin Scope Definition
    66→
    67→**Opening Exploration:**
    68→"Now that we understand what {{project_name}} does, who it serves, and how we'll measure success, let's define what we need to build first.
    69→
    70→**Scope Discovery:**
    71→
    72→- What's the absolute minimum we need to deliver to solve the core problem?
    73→- What features would make users say 'this solves my problem'?
    74→- How do we balance ambition with getting something valuable to users quickly?
    75→
    76→Let's start with the MVP mindset: what's the smallest version that creates real value?"
    77→
    78→### 2. MVP Core Features Definition
    79→
    80→**MVP Feature Questions:**
    81→Define essential features for minimum viable product:
    82→
    83→- "What's the core functionality that must work?"
    84→- "Which features directly address the main problem we're solving?"
    85→- "What would users consider 'incomplete' if it was missing?"
    86→- "What features create the 'aha!' moment we discussed earlier?"
    87→
    88→**MVP Criteria:**
    89→
    90→- **Solves Core Problem:** Addresses the main pain point effectively
    91→- **User Value:** Creates meaningful outcome for target users
    92→- **Feasible:** Achievable with available resources and timeline
    93→- **Testable:** Allows learning and iteration based on user feedback
    94→
    95→### 3. Out of Scope Boundaries
    96→
    97→**Out of Scope Exploration:**
    98→Define what explicitly won't be in MVP:
    99→
   100→- "What features would be nice to have but aren't essential?"
   101→- "What functionality could wait for version 2.0?"
   102→- "What are we intentionally saying 'no' to for now?"
   103→- "How do we communicate these boundaries to stakeholders?"
   104→
   105→**Boundary Setting:**
   106→
   107→- Clear communication about what's not included
   108→- Rationale for deferring certain features
   109→- Timeline considerations for future additions
   110→- Trade-off explanations for stakeholders
   111→
   112→### 4. MVP Success Criteria
   113→
   114→**Success Validation:**
   115→Define what makes the MVP successful:
   116→
   117→- "How will we know the MVP is successful?"
   118→- "What metrics will indicate we should proceed beyond MVP?"
   119→- "What user feedback signals validate our approach?"
   120→- "What's the decision point for scaling beyond MVP?"
   121→
   122→**Success Gates:**
   123→
   124→- User adoption metrics
   125→- Problem validation evidence
   126→- Technical feasibility confirmation
   127→- Business model validation
   128→
   129→### 5. Future Vision Exploration
   130→
   131→**Vision Questions:**
   132→Define the longer-term product vision:
   133→
   134→- "If this is wildly successful, what does it become in 2-3 years?"
   135→- "What capabilities would we add with more resources?"
   136→- "How does the MVP evolve into the full product vision?"
   137→- "What markets or user segments could we expand to?"
   138→
   139→**Future Features:**
   140→
   141→- Post-MVP enhancements that build on core functionality
   142→- Scale considerations and growth capabilities
   143→- Platform or ecosystem expansion opportunities
   144→- Advanced features that differentiate in the long term
   145→
   146→### 6. Generate MVP Scope Content
   147→
   148→**Content to Append:**
   149→Prepare the following structure for document append:
   150→
   151→```markdown
   152→## MVP Scope
   153→
   154→### Core Features
   155→
   156→[Core features content based on conversation]
   157→
   158→### Out of Scope for MVP
   159→
   160→[Out of scope content based on conversation, or N/A if not discussed]
   161→
   162→### MVP Success Criteria
   163→
   164→[MVP success criteria content based on conversation, or N/A if not discussed]
   165→
   166→### Future Vision
   167→
   168→[Future vision content based on conversation, or N/A if not discussed]
   169→```
   170→
   171→### 7. Present MENU OPTIONS
   172→
   173→**Content Presentation:**
   174→"I've defined the MVP scope for {{project_name}} that balances delivering real value with realistic boundaries. This gives us a clear path forward while keeping our options open for future growth.
   175→
   176→**Here's what I'll add to the document:**
   177→[Show the complete markdown content from step 6]
   178→
   179→**Select an Option:** [A] Advanced Elicitation [P] Party Mode [C] Continue"
   180→
   181→#### Menu Handling Logic:
   182→
   183→- IF A: Execute {advancedElicitationTask} with current scope content to optimize scope definition
   184→- IF P: Execute {partyModeWorkflow} to bring different perspectives to validate MVP scope
   185→- IF C: Save content to {outputFile}, update frontmatter with stepsCompleted: [1, 2, 3, 4, 5], then only then load, read entire file, then execute {nextStepFile}
   186→- IF Any other comments or queries: help user respond then [Redisplay Menu Options](#7-present-menu-options)
   187→
   188→#### EXECUTION RULES:
   189→
   190→- ALWAYS halt and wait for user input after presenting menu
   191→- ONLY proceed to next step when user selects 'C'
   192→- After other menu items execution, return to this menu with updated content
   193→- User can chat or ask questions - always respond and then end with display again of the menu options
   194→
   195→## CRITICAL STEP COMPLETION NOTE
   196→
   197→ONLY WHEN [C continue option] is selected and [MVP scope finalized and saved to document with frontmatter updated], will you then load and read fully `{nextStepFile}` to execute and complete the product brief workflow.
   198→
   199→---
   200→
   201→## 🚨 SYSTEM SUCCESS/FAILURE METRICS
   202→
   203→### ✅ SUCCESS:
   204→
   205→- MVP features that solve the core problem effectively
   206→- Clear out-of-scope boundaries that prevent scope creep
   207→- Success criteria that validate MVP approach and inform go/no-go decisions
   208→- Future vision that inspires while maintaining focus on MVP
   209→- A/P/C menu presented and handled correctly with proper task execution
   210→- Content properly appended to document when C selected
   211→- Frontmatter updated with stepsCompleted: [1, 2, 3, 4, 5]
   212→
   213→### ❌ SYSTEM FAILURE:
   214→
   215→- MVP scope too large or includes non-essential features
   216→- Missing clear boundaries leading to scope creep
   217→- No success criteria to validate MVP approach
   218→- Future vision disconnected from MVP foundation
   219→- Not presenting standard A/P/C menu after content generation
   220→- Appending content without user selecting 'C'
   221→- Not updating frontmatter properly
   222→
   223→**Master Rule:** Skipping steps, optimizing sequences, or not following exact instructions is FORBIDDEN and constitutes SYSTEM FAILURE.
   224→