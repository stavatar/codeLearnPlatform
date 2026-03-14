     1→# Step 12: UX Consistency Patterns
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on establishing consistency patterns for common UX situations
    12→- 🎯 COLLABORATIVE pattern definition, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating UX patterns content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper pattern insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define UX patterns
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
    40→- Component strategy from step 11 informs pattern decisions
    41→- User journeys from step 10 identify common pattern needs
    42→- Focus on consistency patterns for common UX situations
    43→
    44→## YOUR TASK:
    45→
    46→Establish UX consistency patterns for common situations like buttons, forms, navigation, and feedback.
    47→
    48→## UX PATTERNS SEQUENCE:
    49→
    50→### 1. Identify Pattern Categories
    51→
    52→Determine which patterns need definition for your product:
    53→"Let's establish consistency patterns for how {{project_name}} behaves in common situations.
    54→
    55→**Pattern Categories to Define:**
    56→
    57→- Button hierarchy and actions
    58→- Feedback patterns (success, error, warning, info)
    59→- Form patterns and validation
    60→- Navigation patterns
    61→- Modal and overlay patterns
    62→- Empty states and loading states
    63→- Search and filtering patterns
    64→
    65→Which categories are most critical for your product? We can go through each thoroughly or focus on the most important ones."
    66→
    67→### 2. Define Critical Patterns First
    68→
    69→Focus on patterns most relevant to your product:
    70→
    71→**For [Critical Pattern Category]:**
    72→"**[Pattern Type] Patterns:**
    73→What should users see/do when they need to [pattern action]?
    74→
    75→**Considerations:**
    76→
    77→- Visual hierarchy (primary vs. secondary actions)
    78→- Feedback mechanisms
    79→- Error recovery
    80→- Accessibility requirements
    81→- Mobile vs. desktop considerations
    82→
    83→**Examples:**
    84→
    85→- [Example 1 for this pattern type]
    86→- [Example 2 for this pattern type]
    87→
    88→How should {{project_name}} handle [pattern type] interactions?"
    89→
    90→### 3. Establish Pattern Guidelines
    91→
    92→Document specific design decisions:
    93→
    94→**Pattern Guidelines Template:**
    95→
    96→```markdown
    97→### [Pattern Type]
    98→
    99→**When to Use:** [Clear usage guidelines]
   100→**Visual Design:** [How it should look]
   101→**Behavior:** [How it should interact]
   102→**Accessibility:** [A11y requirements]
   103→**Mobile Considerations:** [Mobile-specific needs]
   104→**Variants:** [Different states or styles if applicable]
   105→```
   106→
   107→### 4. Design System Integration
   108→
   109→Ensure patterns work with chosen design system:
   110→"**Integration with [Design System]:**
   111→
   112→- How do these patterns complement our design system components?
   113→- What customizations are needed?
   114→- How do we maintain consistency while meeting unique needs?
   115→
   116→**Custom Pattern Rules:**
   117→
   118→- [Custom rule 1]
   119→- [Custom rule 2]
   120→- [Custom rule 3]"
   121→
   122→### 5. Create Pattern Documentation
   123→
   124→Generate comprehensive pattern library:
   125→
   126→**Pattern Library Structure:**
   127→
   128→- Clear usage guidelines for each pattern
   129→- Visual examples and specifications
   130→- Implementation notes for developers
   131→- Accessibility checklists
   132→- Mobile-first considerations
   133→
   134→### 6. Generate UX Patterns Content
   135→
   136→Prepare the content to append to the document:
   137→
   138→#### Content Structure:
   139→
   140→When saving to document, append these Level 2 and Level 3 sections:
   141→
   142→```markdown
   143→## UX Consistency Patterns
   144→
   145→### Button Hierarchy
   146→
   147→[Button hierarchy patterns based on conversation]
   148→
   149→### Feedback Patterns
   150→
   151→[Feedback patterns based on conversation]
   152→
   153→### Form Patterns
   154→
   155→[Form patterns based on conversation]
   156→
   157→### Navigation Patterns
   158→
   159→[Navigation patterns based on conversation]
   160→
   161→### Additional Patterns
   162→
   163→[Additional patterns based on conversation]
   164→```
   165→
   166→### 7. Present Content and Menu
   167→
   168→Show the generated UX patterns content and present choices:
   169→"I've established UX consistency patterns for {{project_name}}. These patterns ensure users have a consistent, predictable experience across all interactions.
   170→
   171→**Here's what I'll add to the document:**
   172→
   173→[Show the complete markdown content from step 6]
   174→
   175→**What would you like to do?**
   176→[A] Advanced Elicitation - Let's refine our UX patterns
   177→[P] Party Mode - Bring different perspectives on consistency patterns
   178→[C] Continue - Save this to the document and move to responsive design
   179→
   180→### 8. Handle Menu Selection
   181→
   182→#### If 'A' (Advanced Elicitation):
   183→
   184→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current UX patterns content
   185→- Process the enhanced pattern insights that come back
   186→- Ask user: "Accept these improvements to the UX patterns? (y/n)"
   187→- If yes: Update content with improvements, then return to A/P/C menu
   188→- If no: Keep original content, then return to A/P/C menu
   189→
   190→#### If 'P' (Party Mode):
   191→
   192→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current UX patterns
   193→- Process the collaborative pattern insights that come back
   194→- Ask user: "Accept these changes to the UX patterns? (y/n)"
   195→- If yes: Update content with improvements, then return to A/P/C menu
   196→- If no: Keep original content, then return to A/P/C menu
   197→
   198→#### If 'C' (Continue):
   199→
   200→- Append the final content to `{output_folder}/ux-design-specification.md`
   201→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]`
   202→- Load `./step-13-responsive-accessibility.md`
   203→
   204→## APPEND TO DOCUMENT:
   205→
   206→When user selects 'C', append the content directly to the document using the structure from step 6.
   207→
   208→## SUCCESS METRICS:
   209→
   210→✅ Critical pattern categories identified and prioritized
   211→✅ Consistency patterns clearly defined and documented
   212→✅ Patterns integrated with chosen design system
   213→✅ Accessibility considerations included for all patterns
   214→✅ Mobile-first approach incorporated
   215→✅ A/P/C menu presented and handled correctly
   216→✅ Content properly appended to document when C selected
   217→
   218→## FAILURE MODES:
   219→
   220→❌ Not identifying the most critical pattern categories
   221→❌ Patterns too generic or not actionable
   222→❌ Missing accessibility considerations
   223→❌ Patterns not aligned with design system
   224→❌ Not considering mobile differences
   225→❌ Not presenting A/P/C menu after content generation
   226→❌ Appending content without user selecting 'C'
   227→
   228→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   229→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   230→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   231→
   232→## NEXT STEP:
   233→
   234→After user selects 'C' and content is saved to document, load `./step-13-responsive-accessibility.md` to define responsive design and accessibility strategy.
   235→
   236→Remember: Do NOT proceed to step-13 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   237→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
