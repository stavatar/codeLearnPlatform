     1→# Step 7: Defining Core Experience
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on defining the core interaction that defines the product
    12→- 🎯 COLLABORATIVE discovery, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating defining experience content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper experience insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define optimal core experience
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
    40→- Core experience from step 3 provides foundation
    41→- Design system choice from step 6 informs implementation
    42→- Focus on the defining interaction that makes the product special
    43→
    44→## YOUR TASK:
    45→
    46→Define the core interaction that, if nailed, makes everything else follow in the user experience.
    47→
    48→## DEFINING EXPERIENCE SEQUENCE:
    49→
    50→### 1. Identify the Defining Experience
    51→
    52→Focus on the core interaction:
    53→"Every successful product has a defining experience - the core interaction that, if we nail it, everything else follows.
    54→
    55→**Think about these famous examples:**
    56→
    57→- Tinder: "Swipe to match with people"
    58→- Snapchat: "Share photos that disappear"
    59→- Instagram: "Share perfect moments with filters"
    60→- Spotify: "Discover and play any song instantly"
    61→
    62→**For {{project_name}}:**
    63→What's the core action that users will describe to their friends?
    64→What's the interaction that makes users feel successful?
    65→If we get ONE thing perfectly right, what should it be?"
    66→
    67→### 2. Explore the User's Mental Model
    68→
    69→Understand how users think about the core task:
    70→"**User Mental Model Questions:**
    71→
    72→- How do users currently solve this problem?
    73→- What mental model do they bring to this task?
    74→- What's their expectation for how this should work?
    75→- Where are they likely to get confused or frustrated?
    76→
    77→**Current Solutions:**
    78→
    79→- What do users love/hate about existing approaches?
    80→- What shortcuts or workarounds do they use?
    81→- What makes existing solutions feel magical or terrible?"
    82→
    83→### 3. Define Success Criteria for Core Experience
    84→
    85→Establish what makes the core interaction successful:
    86→"**Core Experience Success Criteria:**
    87→
    88→- What makes users say 'this just works'?
    89→- When do they feel smart or accomplished?
    90→- What feedback tells them they're doing it right?
    91→- How fast should it feel?
    92→- What should happen automatically?
    93→
    94→**Success Indicators:**
    95→
    96→- [Success indicator 1]
    97→- [Success indicator 2]
    98→- [Success indicator 3]"
    99→
   100→### 4. Identify Novel vs. Established Patterns
   101→
   102→Determine if we need to innovate or can use proven patterns:
   103→"**Pattern Analysis:**
   104→Looking at your core experience, does this:
   105→
   106→- Use established UX patterns that users already understand?
   107→- Require novel interaction design that needs user education?
   108→- Combine familiar patterns in innovative ways?
   109→
   110→**If Novel:**
   111→
   112→- What makes this different from existing approaches?
   113→- How will we teach users this new pattern?
   114→- What familiar metaphors can we use?
   115→
   116→**If Established:**
   117→
   118→- Which proven patterns should we adopt?
   119→- How can we innovate within familiar patterns?
   120→- What's our unique twist on established interactions?"
   121→
   122→### 5. Define Experience Mechanics
   123→
   124→Break down the core interaction into details:
   125→"**Core Experience Mechanics:**
   126→Let's design the step-by-step flow for [defining experience]:
   127→
   128→**1. Initiation:**
   129→
   130→- How does the user start this action?
   131→- What triggers or invites them to begin?
   132→
   133→**2. Interaction:**
   134→
   135→- What does the user actually do?
   136→- What controls or inputs do they use?
   137→- How does the system respond?
   138→
   139→**3. Feedback:**
   140→
   141→- What tells users they're succeeding?
   142→- How do they know when it's working?
   143→- What happens if they make a mistake?
   144→
   145→**4. Completion:**
   146→
   147→- How do users know they're done?
   148→- What's the successful outcome?
   149→- What's next?"
   150→
   151→### 6. Generate Defining Experience Content
   152→
   153→Prepare the content to append to the document:
   154→
   155→#### Content Structure:
   156→
   157→When saving to document, append these Level 2 and Level 3 sections:
   158→
   159→```markdown
   160→## 2. Core User Experience
   161→
   162→### 2.1 Defining Experience
   163→
   164→[Defining experience description based on conversation]
   165→
   166→### 2.2 User Mental Model
   167→
   168→[User mental model analysis based on conversation]
   169→
   170→### 2.3 Success Criteria
   171→
   172→[Success criteria for core experience based on conversation]
   173→
   174→### 2.4 Novel UX Patterns
   175→
   176→[Novel UX patterns analysis based on conversation]
   177→
   178→### 2.5 Experience Mechanics
   179→
   180→[Detailed mechanics for core experience based on conversation]
   181→```
   182→
   183→### 7. Present Content and Menu
   184→
   185→Show the generated defining experience content and present choices:
   186→"I've defined the core experience for {{project_name}} - the interaction that will make users love this product.
   187→
   188→**Here's what I'll add to the document:**
   189→
   190→[Show the complete markdown content from step 6]
   191→
   192→**What would you like to do?**
   193→[A] Advanced Elicitation - Let's refine the core experience definition
   194→[P] Party Mode - Bring different perspectives on the defining interaction
   195→[C] Continue - Save this to the document and move to visual foundation
   196→
   197→### 8. Handle Menu Selection
   198→
   199→#### If 'A' (Advanced Elicitation):
   200→
   201→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current defining experience content
   202→- Process the enhanced experience insights that come back
   203→- Ask user: "Accept these improvements to the defining experience? (y/n)"
   204→- If yes: Update content with improvements, then return to A/P/C menu
   205→- If no: Keep original content, then return to A/P/C menu
   206→
   207→#### If 'P' (Party Mode):
   208→
   209→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current defining experience
   210→- Process the collaborative experience insights that come back
   211→- Ask user: "Accept these changes to the defining experience? (y/n)"
   212→- If yes: Update content with improvements, then return to A/P/C menu
   213→- If no: Keep original content, then return to A/P/C menu
   214→
   215→#### If 'C' (Continue):
   216→
   217→- Append the final content to `{output_folder}/ux-design-specification.md`
   218→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7]`
   219→- Load `./step-08-visual-foundation.md`
   220→
   221→## APPEND TO DOCUMENT:
   222→
   223→When user selects 'C', append the content directly to the document using the structure from step 6.
   224→
   225→## SUCCESS METRICS:
   226→
   227→✅ Defining experience clearly articulated
   228→✅ User mental model thoroughly analyzed
   229→✅ Success criteria established for core interaction
   230→✅ Novel vs. established patterns properly evaluated
   231→✅ Experience mechanics designed in detail
   232→✅ A/P/C menu presented and handled correctly
   233→✅ Content properly appended to document when C selected
   234→
   235→## FAILURE MODES:
   236→
   237→❌ Not identifying the true core interaction
   238→❌ Missing user's mental model and expectations
   239→❌ Not establishing clear success criteria
   240→❌ Not properly evaluating novel vs. established patterns
   241→❌ Experience mechanics too vague or incomplete
   242→❌ Not presenting A/P/C menu after content generation
   243→❌ Appending content without user selecting 'C'
   244→
   245→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   246→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   247→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   248→
   249→## NEXT STEP:
   250→
   251→After user selects 'C' and content is saved to document, load `./step-08-visual-foundation.md` to establish visual design foundation.
   252→
   253→Remember: Do NOT proceed to step-08 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   254→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
