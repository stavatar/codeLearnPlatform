     1→# Step 3: Core Experience Definition
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on defining the core user experience and platform
    12→- 🎯 COLLABORATIVE discovery, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating core experience content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper experience insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define optimal user experience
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
    40→- Project understanding from step 2 informs this step
    41→- No additional data files needed for this step
    42→- Focus on core experience and platform decisions
    43→
    44→## YOUR TASK:
    45→
    46→Define the core user experience, platform requirements, and what makes the interaction effortless.
    47→
    48→## CORE EXPERIENCE DISCOVERY SEQUENCE:
    49→
    50→### 1. Define Core User Action
    51→
    52→Start by identifying the most important user interaction:
    53→"Now let's dig into the heart of the user experience for {{project_name}}.
    54→
    55→**Core Experience Questions:**
    56→
    57→- What's the ONE thing users will do most frequently?
    58→- What user action is absolutely critical to get right?
    59→- What should be completely effortless for users?
    60→- If we nail one interaction, everything else follows - what is it?
    61→
    62→Think about the core loop or primary action that defines your product's value."
    63→
    64→### 2. Explore Platform Requirements
    65→
    66→Determine where and how users will interact:
    67→"Let's define the platform context for {{project_name}}:
    68→
    69→**Platform Questions:**
    70→
    71→- Web, mobile app, desktop, or multiple platforms?
    72→- Will this be primarily touch-based or mouse/keyboard?
    73→- Any specific platform requirements or constraints?
    74→- Do we need to consider offline functionality?
    75→- Any device-specific capabilities we should leverage?"
    76→
    77→### 3. Identify Effortless Interactions
    78→
    79→Surface what should feel magical or completely seamless:
    80→"**Effortless Experience Design:**
    81→
    82→- What user actions should feel completely natural and require zero thought?
    83→- Where do users currently struggle with similar products?
    84→- What interaction, if made effortless, would create delight?
    85→- What should happen automatically without user intervention?
    86→- Where can we eliminate steps that competitors require?"
    87→
    88→### 4. Define Critical Success Moments
    89→
    90→Identify the moments that determine success or failure:
    91→"**Critical Success Moments:**
    92→
    93→- What's the moment where users realize 'this is better'?
    94→- When does the user feel successful or accomplished?
    95→- What interaction, if failed, would ruin the experience?
    96→- What are the make-or-break user flows?
    97→- Where does first-time user success happen?"
    98→
    99→### 5. Synthesize Experience Principles
   100→
   101→Extract guiding principles from the conversation:
   102→"Based on our discussion, I'm hearing these core experience principles for {{project_name}}:
   103→
   104→**Experience Principles:**
   105→
   106→- [Principle 1 based on core action focus]
   107→- [Principle 2 based on effortless interactions]
   108→- [Principle 3 based on platform considerations]
   109→- [Principle 4 based on critical success moments]
   110→
   111→These principles will guide all our UX decisions. Do these capture what's most important?"
   112→
   113→### 6. Generate Core Experience Content
   114→
   115→Prepare the content to append to the document:
   116→
   117→#### Content Structure:
   118→
   119→When saving to document, append these Level 2 and Level 3 sections:
   120→
   121→```markdown
   122→## Core User Experience
   123→
   124→### Defining Experience
   125→
   126→[Core experience definition based on conversation]
   127→
   128→### Platform Strategy
   129→
   130→[Platform requirements and decisions based on conversation]
   131→
   132→### Effortless Interactions
   133→
   134→[Effortless interaction areas identified based on conversation]
   135→
   136→### Critical Success Moments
   137→
   138→[Critical success moments defined based on conversation]
   139→
   140→### Experience Principles
   141→
   142→[Guiding principles for UX decisions based on conversation]
   143→```
   144→
   145→### 7. Present Content and Menu
   146→
   147→Show the generated core experience content and present choices:
   148→"I've defined the core user experience for {{project_name}} based on our conversation. This establishes the foundation for all our UX design decisions.
   149→
   150→**Here's what I'll add to the document:**
   151→
   152→[Show the complete markdown content from step 6]
   153→
   154→**What would you like to do?**
   155→[A] Advanced Elicitation - Let's refine the core experience definition
   156→[P] Party Mode - Bring different perspectives on the user experience
   157→[C] Continue - Save this to the document and move to emotional response definition"
   158→
   159→### 8. Handle Menu Selection
   160→
   161→#### If 'A' (Advanced Elicitation):
   162→
   163→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current core experience content
   164→- Process the enhanced experience insights that come back
   165→- Ask user: "Accept these improvements to the core experience definition? (y/n)"
   166→- If yes: Update content with improvements, then return to A/P/C menu
   167→- If no: Keep original content, then return to A/P/C menu
   168→
   169→#### If 'P' (Party Mode):
   170→
   171→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current core experience definition
   172→- Process the collaborative experience improvements that come back
   173→- Ask user: "Accept these changes to the core experience definition? (y/n)"
   174→- If yes: Update content with improvements, then return to A/P/C menu
   175→- If no: Keep original content, then return to A/P/C menu
   176→
   177→#### If 'C' (Continue):
   178→
   179→- Append the final content to `{output_folder}/ux-design-specification.md`
   180→- Update frontmatter: `stepsCompleted: [1, 2, 3]`
   181→- Load `./step-04-emotional-response.md`
   182→
   183→## APPEND TO DOCUMENT:
   184→
   185→When user selects 'C', append the content directly to the document using the structure from step 6.
   186→
   187→## SUCCESS METRICS:
   188→
   189→✅ Core user action clearly identified and defined
   190→✅ Platform requirements thoroughly explored
   191→✅ Effortless interaction areas identified
   192→✅ Critical success moments mapped out
   193→✅ Experience principles established as guiding framework
   194→✅ A/P/C menu presented and handled correctly
   195→✅ Content properly appended to document when C selected
   196→
   197→## FAILURE MODES:
   198→
   199→❌ Missing the core user action that defines the product
   200→❌ Not properly considering platform requirements
   201→❌ Overlooking what should be effortless for users
   202→❌ Not identifying critical make-or-break interactions
   203→❌ Experience principles too generic or not actionable
   204→❌ Not presenting A/P/C menu after content generation
   205→❌ Appending content without user selecting 'C'
   206→
   207→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   208→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   209→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   210→
   211→## NEXT STEP:
   212→
   213→After user selects 'C' and content is saved to document, load `./step-04-emotional-response.md` to define desired emotional responses.
   214→
   215→Remember: Do NOT proceed to step-04 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   216→