     1→# Step 4: Desired Emotional Response
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on defining desired emotional responses and user feelings
    12→- 🎯 COLLABORATIVE discovery, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating emotional response content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper emotional insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define optimal emotional responses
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
    40→- Core experience definition from step 3 informs emotional response
    41→- No additional data files needed for this step
    42→- Focus on user feelings and emotional design goals
    43→
    44→## YOUR TASK:
    45→
    46→Define the desired emotional responses users should feel when using the product.
    47→
    48→## EMOTIONAL RESPONSE DISCOVERY SEQUENCE:
    49→
    50→### 1. Explore Core Emotional Goals
    51→
    52→Start by understanding the emotional objectives:
    53→"Now let's think about how {{project_name}} should make users feel.
    54→
    55→**Emotional Response Questions:**
    56→
    57→- What should users FEEL when using this product?
    58→- What emotion would make them tell a friend about this?
    59→- How should users feel after accomplishing their primary goal?
    60→- What feeling differentiates this from competitors?
    61→
    62→Common emotional goals: Empowered and in control? Delighted and surprised? Efficient and productive? Creative and inspired? Calm and focused? Connected and engaged?"
    63→
    64→### 2. Identify Emotional Journey Mapping
    65→
    66→Explore feelings at different stages:
    67→"**Emotional Journey Considerations:**
    68→
    69→- How should users feel when they first discover the product?
    70→- What emotion during the core experience/action?
    71→- How should they feel after completing their task?
    72→- What if something goes wrong - what emotional response do we want?
    73→- How should they feel when returning to use it again?"
    74→
    75→### 3. Define Micro-Emotions
    76→
    77→Surface subtle but important emotional states:
    78→"**Micro-Emotions to Consider:**
    79→
    80→- Confidence vs. Confusion
    81→- Trust vs. Skepticism
    82→- Excitement vs. Anxiety
    83→- Accomplishment vs. Frustration
    84→- Delight vs. Satisfaction
    85→- Belonging vs. Isolation
    86→
    87→Which of these emotional states are most critical for your product's success?"
    88→
    89→### 4. Connect Emotions to UX Decisions
    90→
    91→Link feelings to design implications:
    92→"**Design Implications:**
    93→
    94→- If we want users to feel [emotional state], what UX choices support this?
    95→- What interactions might create negative emotions we want to avoid?
    96→- Where can we add moments of delight or surprise?
    97→- How do we build trust and confidence through design?
    98→
    99→**Emotion-Design Connections:**
   100→
   101→- [Emotion 1] → [UX design approach]
   102→- [Emotion 2] → [UX design approach]
   103→- [Emotion 3] → [UX design approach]"
   104→
   105→### 5. Validate Emotional Goals
   106→
   107→Check if emotional goals align with product vision:
   108→"Let me make sure I understand the emotional vision for {{project_name}}:
   109→
   110→**Primary Emotional Goal:** [Summarize main emotional response]
   111→**Secondary Feelings:** [List supporting emotional states]
   112→**Emotions to Avoid:** [List negative emotions to prevent]
   113→
   114→Does this capture the emotional experience you want to create? Any adjustments needed?"
   115→
   116→### 6. Generate Emotional Response Content
   117→
   118→Prepare the content to append to the document:
   119→
   120→#### Content Structure:
   121→
   122→When saving to document, append these Level 2 and Level 3 sections:
   123→
   124→```markdown
   125→## Desired Emotional Response
   126→
   127→### Primary Emotional Goals
   128→
   129→[Primary emotional goals based on conversation]
   130→
   131→### Emotional Journey Mapping
   132→
   133→[Emotional journey mapping based on conversation]
   134→
   135→### Micro-Emotions
   136→
   137→[Micro-emotions identified based on conversation]
   138→
   139→### Design Implications
   140→
   141→[UX design implications for emotional responses based on conversation]
   142→
   143→### Emotional Design Principles
   144→
   145→[Guiding principles for emotional design based on conversation]
   146→```
   147→
   148→### 7. Present Content and Menu
   149→
   150→Show the generated emotional response content and present choices:
   151→"I've defined the desired emotional responses for {{project_name}}. These emotional goals will guide our design decisions to create the right user experience.
   152→
   153→**Here's what I'll add to the document:**
   154→
   155→[Show the complete markdown content from step 6]
   156→
   157→**What would you like to do?**
   158→[A] Advanced Elicitation - Let's refine the emotional response definition
   159→[P] Party Mode - Bring different perspectives on user emotional needs
   160→[C] Continue - Save this to the document and move to inspiration analysis"
   161→
   162→### 8. Handle Menu Selection
   163→
   164→#### If 'A' (Advanced Elicitation):
   165→
   166→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current emotional response content
   167→- Process the enhanced emotional insights that come back
   168→- Ask user: "Accept these improvements to the emotional response definition? (y/n)"
   169→- If yes: Update content with improvements, then return to A/P/C menu
   170→- If no: Keep original content, then return to A/P/C menu
   171→
   172→#### If 'P' (Party Mode):
   173→
   174→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current emotional response definition
   175→- Process the collaborative emotional insights that come back
   176→- Ask user: "Accept these changes to the emotional response definition? (y/n)"
   177→- If yes: Update content with improvements, then return to A/P/C menu
   178→- If no: Keep original content, then return to A/P/C menu
   179→
   180→#### If 'C' (Continue):
   181→
   182→- Append the final content to `{output_folder}/ux-design-specification.md`
   183→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4]`
   184→- Load `./step-05-inspiration.md`
   185→
   186→## APPEND TO DOCUMENT:
   187→
   188→When user selects 'C', append the content directly to the document using the structure from step 6.
   189→
   190→## SUCCESS METRICS:
   191→
   192→✅ Primary emotional goals clearly defined
   193→✅ Emotional journey mapped across user experience
   194→✅ Micro-emotions identified and addressed
   195→✅ Design implications connected to emotional responses
   196→✅ Emotional design principles established
   197→✅ A/P/C menu presented and handled correctly
   198→✅ Content properly appended to document when C selected
   199→
   200→## FAILURE MODES:
   201→
   202→❌ Missing core emotional goals or being too generic
   203→❌ Not considering emotional journey across different stages
   204→❌ Overlooking micro-emotions that impact user satisfaction
   205→❌ Not connecting emotional goals to specific UX design choices
   206→❌ Emotional principles too vague or not actionable
   207→❌ Not presenting A/P/C menu after content generation
   208→❌ Appending content without user selecting 'C'
   209→
   210→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   211→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   212→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   213→
   214→## NEXT STEP:
   215→
   216→After user selects 'C' and content is saved to document, load `./step-05-inspiration.md` to analyze UX patterns from inspiring products.
   217→
   218→Remember: Do NOT proceed to step-05 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   219→