     1→# Step 11: Component Strategy
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on defining component library strategy and custom components
    12→- 🎯 COLLABORATIVE component planning, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating component strategy content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper component insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define component strategy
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
    40→- Design system choice from step 6 determines available components
    41→- User journeys from step 10 identify component needs
    42→- Focus on defining custom components and implementation strategy
    43→
    44→## YOUR TASK:
    45→
    46→Define component library strategy and design custom components not covered by the design system.
    47→
    48→## COMPONENT STRATEGY SEQUENCE:
    49→
    50→### 1. Analyze Design System Coverage
    51→
    52→Review what components are available vs. needed:
    53→"Based on our chosen design system [design system from step 6], let's identify what components are already available and what we need to create custom.
    54→
    55→**Available from Design System:**
    56→[List of components available in chosen design system]
    57→
    58→**Components Needed for {{project_name}}:**
    59→Looking at our user journeys and design direction, we need:
    60→
    61→- [Component need 1 from journey analysis]
    62→- [Component need 2 from design requirements]
    63→- [Component need 3 from core experience]
    64→
    65→**Gap Analysis:**
    66→
    67→- [Gap 1 - needed but not available]
    68→- [Gap 2 - needed but not available]"
    69→
    70→### 2. Design Custom Components
    71→
    72→For each custom component needed, design thoroughly:
    73→
    74→**For each custom component:**
    75→"**[Component Name] Design:**
    76→
    77→**Purpose:** What does this component do for users?
    78→**Content:** What information or data does it display?
    79→**Actions:** What can users do with this component?
    80→**States:** What different states does it have? (default, hover, active, disabled, error, etc.)
    81→**Variants:** Are there different sizes or styles needed?
    82→**Accessibility:** What ARIA labels and keyboard support needed?
    83→
    84→Let's walk through each custom component systematically."
    85→
    86→### 3. Document Component Specifications
    87→
    88→Create detailed specifications for each component:
    89→
    90→**Component Specification Template:**
    91→
    92→```markdown
    93→### [Component Name]
    94→
    95→**Purpose:** [Clear purpose statement]
    96→**Usage:** [When and how to use]
    97→**Anatomy:** [Visual breakdown of parts]
    98→**States:** [All possible states with descriptions]
    99→**Variants:** [Different sizes/styles if applicable]
   100→**Accessibility:** [ARIA labels, keyboard navigation]
   101→**Content Guidelines:** [What content works best]
   102→**Interaction Behavior:** [How users interact]
   103→```
   104→
   105→### 4. Define Component Strategy
   106→
   107→Establish overall component library approach:
   108→"**Component Strategy:**
   109→
   110→**Foundation Components:** (from design system)
   111→
   112→- [Foundation component 1]
   113→- [Foundation component 2]
   114→
   115→**Custom Components:** (designed in this step)
   116→
   117→- [Custom component 1 with rationale]
   118→- [Custom component 2 with rationale]
   119→
   120→**Implementation Approach:**
   121→
   122→- Build custom components using design system tokens
   123→- Ensure consistency with established patterns
   124→- Follow accessibility best practices
   125→- Create reusable patterns for common use cases"
   126→
   127→### 5. Plan Implementation Roadmap
   128→
   129→Define how and when to build components:
   130→"**Implementation Roadmap:**
   131→
   132→**Phase 1 - Core Components:**
   133→
   134→- [Component 1] - needed for [critical flow]
   135→- [Component 2] - needed for [critical flow]
   136→
   137→**Phase 2 - Supporting Components:**
   138→
   139→- [Component 3] - enhances [user experience]
   140→- [Component 4] - supports [design pattern]
   141→
   142→**Phase 3 - Enhancement Components:**
   143→
   144→- [Component 5] - optimizes [user journey]
   145→- [Component 6] - adds [special feature]
   146→
   147→This roadmap helps prioritize development based on user journey criticality."
   148→
   149→### 6. Generate Component Strategy Content
   150→
   151→Prepare the content to append to the document:
   152→
   153→#### Content Structure:
   154→
   155→When saving to document, append these Level 2 and Level 3 sections:
   156→
   157→```markdown
   158→## Component Strategy
   159→
   160→### Design System Components
   161→
   162→[Analysis of available design system components based on conversation]
   163→
   164→### Custom Components
   165→
   166→[Custom component specifications based on conversation]
   167→
   168→### Component Implementation Strategy
   169→
   170→[Component implementation strategy based on conversation]
   171→
   172→### Implementation Roadmap
   173→
   174→[Implementation roadmap based on conversation]
   175→```
   176→
   177→### 7. Present Content and Menu
   178→
   179→Show the generated component strategy content and present choices:
   180→"I've defined the component strategy for {{project_name}}. This balances using proven design system components with custom components for your unique needs.
   181→
   182→**Here's what I'll add to the document:**
   183→
   184→[Show the complete markdown content from step 6]
   185→
   186→**What would you like to do?**
   187→[A] Advanced Elicitation - Let's refine our component strategy
   188→[P] Party Mode - Bring technical perspectives on component design
   189→[C] Continue - Save this to the document and move to UX patterns
   190→
   191→### 8. Handle Menu Selection
   192→
   193→#### If 'A' (Advanced Elicitation):
   194→
   195→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current component strategy content
   196→- Process the enhanced component insights that come back
   197→- Ask user: "Accept these improvements to the component strategy? (y/n)"
   198→- If yes: Update content with improvements, then return to A/P/C menu
   199→- If no: Keep original content, then return to A/P/C menu
   200→
   201→#### If 'P' (Party Mode):
   202→
   203→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current component strategy
   204→- Process the collaborative component insights that come back
   205→- Ask user: "Accept these changes to the component strategy? (y/n)"
   206→- If yes: Update content with improvements, then return to A/P/C menu
   207→- If no: Keep original content, then return to A/P/C menu
   208→
   209→#### If 'C' (Continue):
   210→
   211→- Append the final content to `{output_folder}/ux-design-specification.md`
   212→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]`
   213→- Load `./step-12-ux-patterns.md`
   214→
   215→## APPEND TO DOCUMENT:
   216→
   217→When user selects 'C', append the content directly to the document using the structure from step 6.
   218→
   219→## SUCCESS METRICS:
   220→
   221→✅ Design system coverage properly analyzed
   222→✅ All custom components thoroughly specified
   223→✅ Component strategy clearly defined
   224→✅ Implementation roadmap prioritized by user need
   225→✅ Accessibility considered for all components
   226→✅ A/P/C menu presented and handled correctly
   227→✅ Content properly appended to document when C selected
   228→
   229→## FAILURE MODES:
   230→
   231→❌ Not analyzing design system coverage properly
   232→❌ Custom components not thoroughly specified
   233→❌ Missing accessibility considerations
   234→❌ Component strategy not aligned with user journeys
   235→❌ Implementation roadmap not prioritized effectively
   236→❌ Not presenting A/P/C menu after content generation
   237→❌ Appending content without user selecting 'C'
   238→
   239→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   240→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   241→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   242→
   243→## NEXT STEP:
   244→
   245→After user selects 'C' and content is saved to document, load `./step-12-ux-patterns.md` to define UX consistency patterns.
   246→
   247→Remember: Do NOT proceed to step-12 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   248→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
