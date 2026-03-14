     1→# Step 10: User Journey Flows
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on designing user flows and journey interactions
    12→- 🎯 COLLABORATIVE flow design, not assumption-based layouts
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating user journey content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper journey insights
    27→- **P (Party Mode)**: Bring multiple perspectives to design user flows
    28→- **C (Continue)**: Save the content to the document and proceed to next step
    29→
    30→## PROTOCOL INTEGRATION:
    31→
    32→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    33→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    34→- PROTOCOLS always return to this step's A/P/C menu
    35→- User accepts/rejects protocol changes before proceeding
    36→
    37→## CONTEXT BOUNDARIES:
    38→
    39→- Current document and frontmatter from previous steps are available
    40→- Design direction from step 9 informs flow layout and visual design
    41→- Core experience from step 7 defines key journey interactions
    42→- Focus on designing detailed user flows with Mermaid diagrams
    43→
    44→## YOUR TASK:
    45→
    46→Design detailed user journey flows for critical user interactions.
    47→
    48→## USER JOURNEY FLOWS SEQUENCE:
    49→
    50→### 1. Load PRD User Journeys as Foundation
    51→
    52→Start with user journeys already defined in the PRD:
    53→"Great! Since we have the PRD available, let's build on the user journeys already documented there.
    54→
    55→**Existing User Journeys from PRD:**
    56→I've already loaded these user journeys from your PRD:
    57→[Journey narratives from PRD input documents]
    58→
    59→These journeys tell us **who** users are and **why** they take certain actions. Now we need to design **how** those journeys work in detail.
    60→
    61→**Critical Journeys to Design Flows For:**
    62→Looking at the PRD journeys, I need to design detailed interaction flows for:
    63→
    64→- [Critical journey 1 identified from PRD narratives]
    65→- [Critical journey 2 identified from PRD narratives]
    66→- [Critical journey 3 identified from PRD narratives]
    67→
    68→The PRD gave us the stories - now we design the mechanics!"
    69→
    70→### 2. Design Each Journey Flow
    71→
    72→For each critical journey, design detailed flow:
    73→
    74→**For [Journey Name]:**
    75→"Let's design the flow for users accomplishing [journey goal].
    76→
    77→**Flow Design Questions:**
    78→
    79→- How do users start this journey? (entry point)
    80→- What information do they need at each step?
    81→- What decisions do they need to make?
    82→- How do they know they're progressing successfully?
    83→- What does success look like for this journey?
    84→- Where might they get confused or stuck?
    85→- How do they recover from errors?"
    86→
    87→### 3. Create Flow Diagrams
    88→
    89→Visualize each journey with Mermaid diagrams:
    90→"I'll create detailed flow diagrams for each journey showing:
    91→
    92→**[Journey Name] Flow:**
    93→
    94→- Entry points and triggers
    95→- Decision points and branches
    96→- Success and failure paths
    97→- Error recovery mechanisms
    98→- Progressive disclosure of information
    99→
   100→Each diagram will map the complete user experience from start to finish."
   101→
   102→### 4. Optimize for Efficiency and Delight
   103→
   104→Refine flows for optimal user experience:
   105→"**Flow Optimization:**
   106→For each journey, let's ensure we're:
   107→
   108→- Minimizing steps to value (getting users to success quickly)
   109→- Reducing cognitive load at each decision point
   110→- Providing clear feedback and progress indicators
   111→- Creating moments of delight or accomplishment
   112→- Handling edge cases and error recovery gracefully
   113→
   114→**Specific Optimizations:**
   115→
   116→- [Optimization 1 for journey efficiency]
   117→- [Optimization 2 for user delight]
   118→- [Optimization 3 for error handling]"
   119→
   120→### 5. Document Journey Patterns
   121→
   122→Extract reusable patterns across journeys:
   123→"**Journey Patterns:**
   124→Across these flows, I'm seeing some common patterns we can standardize:
   125→
   126→**Navigation Patterns:**
   127→
   128→- [Navigation pattern 1]
   129→- [Navigation pattern 2]
   130→
   131→**Decision Patterns:**
   132→
   133→- [Decision pattern 1]
   134→- [Decision pattern 2]
   135→
   136→**Feedback Patterns:**
   137→
   138→- [Feedback pattern 1]
   139→- [Feedback pattern 2]
   140→
   141→These patterns will ensure consistency across all user experiences."
   142→
   143→### 6. Generate User Journey Content
   144→
   145→Prepare the content to append to the document:
   146→
   147→#### Content Structure:
   148→
   149→When saving to document, append these Level 2 and Level 3 sections:
   150→
   151→```markdown
   152→## User Journey Flows
   153→
   154→### [Journey 1 Name]
   155→
   156→[Journey 1 description and Mermaid diagram]
   157→
   158→### [Journey 2 Name]
   159→
   160→[Journey 2 description and Mermaid diagram]
   161→
   162→### Journey Patterns
   163→
   164→[Journey patterns identified based on conversation]
   165→
   166→### Flow Optimization Principles
   167→
   168→[Flow optimization principles based on conversation]
   169→```
   170→
   171→### 7. Present Content and Menu
   172→
   173→Show the generated user journey content and present choices:
   174→"I've designed detailed user journey flows for {{project_name}}. These flows will guide the detailed design of each user interaction.
   175→
   176→**Here's what I'll add to the document:**
   177→
   178→[Show the complete markdown content from step 6]
   179→
   180→**What would you like to do?**
   181→[A] Advanced Elicitation - Let's refine our user journey designs
   182→[P] Party Mode - Bring different perspectives on user flows
   183→[C] Continue - Save this to the document and move to component strategy
   184→
   185→### 8. Handle Menu Selection
   186→
   187→#### If 'A' (Advanced Elicitation):
   188→
   189→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current user journey content
   190→- Process the enhanced journey insights that come back
   191→- Ask user: "Accept these improvements to the user journeys? (y/n)"
   192→- If yes: Update content with improvements, then return to A/P/C menu
   193→- If no: Keep original content, then return to A/P/C menu
   194→
   195→#### If 'P' (Party Mode):
   196→
   197→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current user journeys
   198→- Process the collaborative journey insights that come back
   199→- Ask user: "Accept these changes to the user journeys? (y/n)"
   200→- If yes: Update content with improvements, then return to A/P/C menu
   201→- If no: Keep original content, then return to A/P/C menu
   202→
   203→#### If 'C' (Continue):
   204→
   205→- Append the final content to `{output_folder}/ux-design-specification.md`
   206→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
   207→- Load `./step-11-component-strategy.md`
   208→
   209→## APPEND TO DOCUMENT:
   210→
   211→When user selects 'C', append the content directly to the document using the structure from step 6.
   212→
   213→## SUCCESS METRICS:
   214→
   215→✅ Critical user journeys identified and designed
   216→✅ Detailed flow diagrams created for each journey
   217→✅ Flows optimized for efficiency and user delight
   218→✅ Common journey patterns extracted and documented
   219→✅ A/P/C menu presented and handled correctly
   220→✅ Content properly appended to document when C selected
   221→
   222→## FAILURE MODES:
   223→
   224→❌ Not identifying all critical user journeys
   225→❌ Flows too complex or not optimized for user success
   226→❌ Missing error recovery paths
   227→❌ Not extracting reusable patterns across journeys
   228→❌ Flow diagrams unclear or incomplete
   229→❌ Not presenting A/P/C menu after content generation
   230→❌ Appending content without user selecting 'C'
   231→
   232→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   233→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   234→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   235→
   236→## NEXT STEP:
   237→
   238→After user selects 'C' and content is saved to document, load `./step-11-component-strategy.md` to define component library strategy.
   239→
   240→Remember: Do NOT proceed to step-11 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   241→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
