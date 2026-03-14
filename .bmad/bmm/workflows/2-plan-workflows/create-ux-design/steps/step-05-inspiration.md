     1→# Step 5: UX Pattern Analysis & Inspiration
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on analyzing existing UX patterns and extracting inspiration
    12→- 🎯 COLLABORATIVE discovery, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating inspiration analysis content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper pattern insights
    27→- **P ( Party Mode)**: Bring multiple perspectives to analyze UX patterns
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
    40→- Emotional response goals from step 4 inform pattern analysis
    41→- No additional data files needed for this step
    42→- Focus on analyzing existing UX patterns and extracting lessons
    43→
    44→## YOUR TASK:
    45→
    46→Analyze inspiring products and UX patterns to inform design decisions for the current project.
    47→
    48→## INSPIRATION ANALYSIS SEQUENCE:
    49→
    50→### 1. Identify User's Favorite Apps
    51→
    52→Start by gathering inspiration sources:
    53→"Let's learn from products your users already love and use regularly.
    54→
    55→**Inspiration Questions:**
    56→
    57→- Name 2-3 apps your target users already love and USE frequently
    58→- For each one, what do they do well from a UX perspective?
    59→- What makes the experience compelling or delightful?
    60→- What keeps users coming back to these apps?
    61→
    62→Think about apps in your category or even unrelated products that have great UX."
    63→
    64→### 2. Analyze UX Patterns and Principles
    65→
    66→Break down what makes these apps successful:
    67→"For each inspiring app, let's analyze their UX success:
    68→
    69→**For [App Name]:**
    70→
    71→- What core problem does it solve elegantly?
    72→- What makes the onboarding experience effective?
    73→- How do they handle navigation and information hierarchy?
    74→- What are their most innovative or delightful interactions?
    75→- What visual design choices support the user experience?
    76→- How do they handle errors or edge cases?"
    77→
    78→### 3. Extract Transferable Patterns
    79→
    80→Identify patterns that could apply to your project:
    81→"**Transferable UX Patterns:**
    82→Looking across these inspiring apps, I see patterns we could adapt:
    83→
    84→**Navigation Patterns:**
    85→
    86→- [Pattern 1] - could work for your [specific use case]
    87→- [Pattern 2] - might solve your [specific challenge]
    88→
    89→**Interaction Patterns:**
    90→
    91→- [Pattern 1] - excellent for [your user goal]
    92→- [Pattern 2] - addresses [your user pain point]
    93→
    94→**Visual Patterns:**
    95→
    96→- [Pattern 1] - supports your [emotional goal]
    97→- [Pattern 2] - aligns with your [platform requirements]
    98→
    99→Which of these patterns resonate most for your product?"
   100→
   101→### 4. Identify Anti-Patterns to Avoid
   102→
   103→Surface what not to do based on analysis:
   104→"**UX Anti-Patterns to Avoid:**
   105→From analyzing both successes and failures in your space, here are patterns to avoid:
   106→
   107→- [Anti-pattern 1] - users find this confusing/frustrating
   108→- [Anti-pattern 2] - this creates unnecessary friction
   109→- [Anti-pattern 3] - doesn't align with your [emotional goals]
   110→
   111→Learning from others' mistakes is as important as learning from their successes."
   112→
   113→### 5. Define Design Inspiration Strategy
   114→
   115→Create a clear strategy for using this inspiration:
   116→"**Design Inspiration Strategy:**
   117→
   118→**What to Adopt:**
   119→
   120→- [Specific pattern] - because it supports [your core experience]
   121→- [Specific pattern] - because it aligns with [user needs]
   122→
   123→**What to Adapt:**
   124→
   125→- [Specific pattern] - modify for [your unique requirements]
   126→- [Specific pattern] - simplify for [your user skill level]
   127→
   128→**What to Avoid:**
   129→
   130→- [Specific anti-pattern] - conflicts with [your goals]
   131→- [Specific anti-pattern] - doesn't fit [your platform]
   132→
   133→This strategy will guide our design decisions while keeping {{project_name}} unique."
   134→
   135→### 6. Generate Inspiration Analysis Content
   136→
   137→Prepare the content to append to the document:
   138→
   139→#### Content Structure:
   140→
   141→When saving to document, append these Level 2 and Level 3 sections:
   142→
   143→```markdown
   144→## UX Pattern Analysis & Inspiration
   145→
   146→### Inspiring Products Analysis
   147→
   148→[Analysis of inspiring products based on conversation]
   149→
   150→### Transferable UX Patterns
   151→
   152→[Transferable patterns identified based on conversation]
   153→
   154→### Anti-Patterns to Avoid
   155→
   156→[Anti-patterns to avoid based on conversation]
   157→
   158→### Design Inspiration Strategy
   159→
   160→[Strategy for using inspiration based on conversation]
   161→```
   162→
   163→### 7. Present Content and Menu
   164→
   165→Show the generated inspiration analysis content and present choices:
   166→"I've analyzed inspiring UX patterns and products to inform our design strategy for {{project_name}}. This gives us a solid foundation of proven patterns to build upon.
   167→
   168→**Here's what I'll add to the document:**
   169→
   170→[Show the complete markdown content from step 6]
   171→
   172→**What would you like to do?**
   173→[A] Advanced Elicitation - Let's deepen our UX pattern analysis
   174→[P] Party Mode - Bring different perspectives on inspiration sources
   175→[C] Continue - Save this to the document and move to design system choice"
   176→
   177→### 8. Handle Menu Selection
   178→
   179→#### If 'A' (Advanced Elicitation):
   180→
   181→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current inspiration analysis content
   182→- Process the enhanced pattern insights that come back
   183→- Ask user: "Accept these improvements to the inspiration analysis? (y/n)"
   184→- If yes: Update content with improvements, then return to A/P/C menu
   185→- If no: Keep original content, then return to A/P/C menu
   186→
   187→#### If 'P' (Party Mode):
   188→
   189→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current inspiration analysis
   190→- Process the collaborative pattern insights that come back
   191→- Ask user: "Accept these changes to the inspiration analysis? (y/n)"
   192→- If yes: Update content with improvements, then return to A/P/C menu
   193→- If no: Keep original content, then return to A/P/C menu
   194→
   195→#### If 'C' (Continue):
   196→
   197→- Append the final content to `{output_folder}/ux-design-specification.md`
   198→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5]`
   199→- Load `./step-06-design-system.md`
   200→
   201→## APPEND TO DOCUMENT:
   202→
   203→When user selects 'C', append the content directly to the document using the structure from step 6.
   204→
   205→## SUCCESS METRICS:
   206→
   207→✅ Inspiring products identified and analyzed thoroughly
   208→✅ UX patterns extracted and categorized effectively
   209→✅ Transferable patterns identified for current project
   210→✅ Anti-patterns identified to avoid common mistakes
   211→✅ Clear design inspiration strategy established
   212→✅ A/P/C menu presented and handled correctly
   213→✅ Content properly appended to document when C selected
   214→
   215→## FAILURE MODES:
   216→
   217→❌ Not getting specific examples of inspiring products
   218→❌ Surface-level analysis without deep pattern extraction
   219→❌ Missing opportunities for pattern adaptation
   220→❌ Not identifying relevant anti-patterns to avoid
   221→❌ Strategy too generic or not actionable
   222→❌ Not presenting A/P/C menu after content generation
   223→❌ Appending content without user selecting 'C'
   224→
   225→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   226→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   227→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   228→
   229→## NEXT STEP:
   230→
   231→After user selects 'C' and content is saved to document, load `./step-06-design-system.md` to choose the appropriate design system approach.
   232→
   233→Remember: Do NOT proceed to step-06 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   234→