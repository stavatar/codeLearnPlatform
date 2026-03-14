     1→# Step 2: Project Understanding
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on understanding project context and user needs
    12→- 🎯 COLLABORATIVE discovery, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating project understanding content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper project insights
    27→- **P (Party Mode)**: Bring multiple perspectives to understand project context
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
    39→- Current document and frontmatter from step 1 are available
    40→- Input documents (PRD, briefs, epics) already loaded are in memory
    41→- No additional data files needed for this step
    42→- Focus on project and user understanding
    43→
    44→## YOUR TASK:
    45→
    46→Understand the project context, target users, and what makes this product special from a UX perspective.
    47→
    48→## PROJECT DISCOVERY SEQUENCE:
    49→
    50→### 1. Review Loaded Context
    51→
    52→Start by analyzing what we know from the loaded documents:
    53→"Based on the project documentation we have loaded, let me confirm what I'm understanding about {{project_name}}.
    54→
    55→**From the documents:**
    56→{summary of key insights from loaded PRD, briefs, and other context documents}
    57→
    58→**Target Users:**
    59→{summary of user information from loaded documents}
    60→
    61→**Key Features/Goals:**
    62→{summary of main features and goals from loaded documents}
    63→
    64→Does this match your understanding? Are there any corrections or additions you'd like to make?"
    65→
    66→### 2. Fill Context Gaps (If no documents or gaps exist)
    67→
    68→If no documents were loaded or key information is missing:
    69→"Since we don't have complete documentation, let's start with the essentials:
    70→
    71→**What are you building?** (Describe your product in 1-2 sentences)
    72→
    73→**Who is this for?** (Describe your ideal user or target audience)
    74→
    75→**What makes this special or different?** (What's the unique value proposition?)
    76→
    77→**What's the main thing users will do with this?** (Core user action or goal)"
    78→
    79→### 3. Explore User Context Deeper
    80→
    81→Dive into user understanding:
    82→"Let me understand your users better to inform the UX design:
    83→
    84→**User Context Questions:**
    85→
    86→- What problem are users trying to solve?
    87→- What frustrates them with current solutions?
    88→- What would make them say 'this is exactly what I needed'?
    89→- How tech-savvy are your target users?
    90→- What devices will they use most?
    91→- When/where will they use this product?"
    92→
    93→### 4. Identify UX Design Challenges
    94→
    95→Surface the key UX challenges to address:
    96→"From what we've discussed, I'm seeing some key UX design considerations:
    97→
    98→**Design Challenges:**
    99→
   100→- [Identify 2-3 key UX challenges based on project type and user needs]
   101→- [Note any platform-specific considerations]
   102→- [Highlight any complex user flows or interactions]
   103→
   104→**Design Opportunities:**
   105→
   106→- [Identify 2-3 areas where great UX could create competitive advantage]
   107→- [Note any opportunities for innovative UX patterns]
   108→
   109→Does this capture the key UX considerations we need to address?"
   110→
   111→### 5. Generate Project Understanding Content
   112→
   113→Prepare the content to append to the document:
   114→
   115→#### Content Structure:
   116→
   117→When saving to document, append these Level 2 and Level 3 sections:
   118→
   119→```markdown
   120→## Executive Summary
   121→
   122→### Project Vision
   123→
   124→[Project vision summary based on conversation]
   125→
   126→### Target Users
   127→
   128→[Target user descriptions based on conversation]
   129→
   130→### Key Design Challenges
   131→
   132→[Key UX challenges identified based on conversation]
   133→
   134→### Design Opportunities
   135→
   136→[Design opportunities identified based on conversation]
   137→```
   138→
   139→### 6. Present Content and Menu
   140→
   141→Show the generated project understanding content and present choices:
   142→"I've documented our understanding of {{project_name}} from a UX perspective. This will guide all our design decisions moving forward.
   143→
   144→**Here's what I'll add to the document:**
   145→
   146→[Show the complete markdown content from step 5]
   147→
   148→**What would you like to do?**
   149→[A] Advanced Elicitation - Let's dive deeper into project understanding
   150→[P] Party Mode - Bring different perspectives on user needs and challenges
   151→[C] Continue - Save this to the document and move to core experience definition"
   152→
   153→### 7. Handle Menu Selection
   154→
   155→#### If 'A' (Advanced Elicitation):
   156→
   157→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current project understanding content
   158→- Process the enhanced project insights that come back
   159→- Ask user: "Accept these improvements to the project understanding? (y/n)"
   160→- If yes: Update content with improvements, then return to A/P/C menu
   161→- If no: Keep original content, then return to A/P/C menu
   162→
   163→#### If 'P' (Party Mode):
   164→
   165→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current project understanding
   166→- Process the collaborative insights and different perspectives that come back
   167→- Ask user: "Accept these changes to the project understanding? (y/n)"
   168→- If yes: Update content with improvements, then return to A/P/C menu
   169→- If no: Keep original content, then return to A/P/C menu
   170→
   171→#### If 'C' (Continue):
   172→
   173→- Append the final content to `{output_folder}/ux-design-specification.md`
   174→- Update frontmatter: `stepsCompleted: [1, 2]`
   175→- Load `./step-03-core-experience.md`
   176→
   177→## APPEND TO DOCUMENT:
   178→
   179→When user selects 'C', append the content directly to the document using the structure from step 5.
   180→
   181→## SUCCESS METRICS:
   182→
   183→✅ All available context documents reviewed and synthesized
   184→✅ Project vision clearly articulated
   185→✅ Target users well understood
   186→✅ Key UX challenges identified
   187→✅ Design opportunities surfaced
   188→✅ A/P/C menu presented and handled correctly
   189→✅ Content properly appended to document when C selected
   190→
   191→## FAILURE MODES:
   192→
   193→❌ Not reviewing loaded context documents thoroughly
   194→❌ Making assumptions about users without asking
   195→❌ Missing key UX challenges that will impact design
   196→❌ Not identifying design opportunities
   197→❌ Generating generic content without real project insight
   198→❌ Not presenting A/P/C menu after content generation
   199→❌ Appending content without user selecting 'C'
   200→
   201→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   202→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   203→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   204→
   205→## NEXT STEP:
   206→
   207→After user selects 'C' and content is saved to document, load `./step-03-core-experience.md` to define the core user experience.
   208→
   209→Remember: Do NOT proceed to step-03 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   210→