     1→# Step 6: Design System Choice
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on choosing appropriate design system approach
    12→- 🎯 COLLABORATIVE decision-making, not recommendation-only
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating design system decision content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper design system insights
    27→- **P (Party Mode)**: Bring multiple perspectives to evaluate design system options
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
    40→- Platform requirements from step 3 inform design system choice
    41→- Inspiration patterns from step 5 guide design system selection
    42→- Focus on choosing foundation for consistent design
    43→
    44→## YOUR TASK:
    45→
    46→Choose appropriate design system approach based on project requirements and constraints.
    47→
    48→## DESIGN SYSTEM CHOICE SEQUENCE:
    49→
    50→### 1. Present Design System Options
    51→
    52→Educate about design system approaches:
    53→"For {{project_name}}, we need to choose a design system foundation. Think of design systems like LEGO blocks for UI - they provide proven components and patterns, ensuring consistency and speeding development.
    54→
    55→**Design System Approaches:**
    56→
    57→**1. Custom Design System**
    58→
    59→- Complete visual uniqueness
    60→- Full control over every component
    61→- Higher initial investment
    62→- Perfect for established brands with unique needs
    63→
    64→**2. Established System (Material Design, Ant Design, etc.)**
    65→
    66→- Fast development with proven patterns
    67→- Great defaults and accessibility built-in
    68→- Less visual differentiation
    69→- Ideal for startups or internal tools
    70→
    71→**3. Themeable System (MUI, Chakra UI, Tailwind UI)**
    72→
    73→- Customizable with strong foundation
    74→- Brand flexibility with proven components
    75→- Moderate learning curve
    76→- Good balance of speed and uniqueness
    77→
    78→Which direction feels right for your project?"
    79→
    80→### 2. Analyze Project Requirements
    81→
    82→Guide decision based on project context:
    83→"**Let's consider your specific needs:**
    84→
    85→**Based on our previous conversations:**
    86→
    87→- Platform: [platform from step 3]
    88→- Timeline: [inferred from user conversation]
    89→- Team Size: [inferred from user conversation]
    90→- Brand Requirements: [inferred from user conversation]
    91→- Technical Constraints: [inferred from user conversation]
    92→
    93→**Decision Factors:**
    94→
    95→- Need for speed vs. need for uniqueness
    96→- Brand guidelines or existing visual identity
    97→- Team's design expertise
    98→- Long-term maintenance considerations
    99→- Integration requirements with existing systems"
   100→
   101→### 3. Explore Specific Design System Options
   102→
   103→Dive deeper into relevant options:
   104→"**Recommended Options Based on Your Needs:**
   105→
   106→**For [Your Platform Type]:**
   107→
   108→- [Option 1] - [Key benefit] - [Best for scenario]
   109→- [Option 2] - [Key benefit] - [Best for scenario]
   110→- [Option 3] - [Key benefit] - [Best for scenario]
   111→
   112→**Considerations:**
   113→
   114→- Component library size and quality
   115→- Documentation and community support
   116→- Customization capabilities
   117→- Accessibility compliance
   118→- Performance characteristics
   119→- Learning curve for your team"
   120→
   121→### 4. Facilitate Decision Process
   122→
   123→Help user make informed choice:
   124→"**Decision Framework:**
   125→
   126→1. What's most important: Speed, uniqueness, or balance?
   127→2. How much design expertise does your team have?
   128→3. Are there existing brand guidelines to follow?
   129→4. What's your timeline and budget?
   130→5. Long-term maintenance needs?
   131→
   132→Let's evaluate options based on your answers to these questions."
   133→
   134→### 5. Finalize Design System Choice
   135→
   136→Confirm and document the decision:
   137→"Based on our analysis, I recommend [Design System Choice] for {{project_name}}.
   138→
   139→**Rationale:**
   140→
   141→- [Reason 1 based on project needs]
   142→- [Reason 2 based on constraints]
   143→- [Reason 3 based on team considerations]
   144→
   145→**Next Steps:**
   146→
   147→- We'll customize this system to match your brand and needs
   148→- Define component strategy for custom components needed
   149→- Establish design tokens and patterns
   150→
   151→Does this design system choice feel right to you?"
   152→
   153→### 6. Generate Design System Content
   154→
   155→Prepare the content to append to the document:
   156→
   157→#### Content Structure:
   158→
   159→When saving to document, append these Level 2 and Level 3 sections:
   160→
   161→```markdown
   162→## Design System Foundation
   163→
   164→### 1.1 Design System Choice
   165→
   166→[Design system choice based on conversation]
   167→
   168→### Rationale for Selection
   169→
   170→[Rationale for design system selection based on conversation]
   171→
   172→### Implementation Approach
   173→
   174→[Implementation approach based on chosen system]
   175→
   176→### Customization Strategy
   177→
   178→[Customization strategy based on project needs]
   179→```
   180→
   181→### 7. Present Content and Menu
   182→
   183→Show the generated design system content and present choices:
   184→"I've documented our design system choice for {{project_name}}. This foundation will ensure consistency and speed up development.
   185→
   186→**Here's what I'll add to the document:**
   187→
   188→[Show the complete markdown content from step 6]
   189→
   190→**What would you like to do?**
   191→[A] Advanced Elicitation - Let's refine our design system decision
   192→[P] Party Mode - Bring technical perspectives on design systems
   193→[C] Continue - Save this to the document and move to defining experience
   194→
   195→### 8. Handle Menu Selection
   196→
   197→#### If 'A' (Advanced Elicitation):
   198→
   199→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current design system content
   200→- Process the enhanced design system insights that come back
   201→- Ask user: "Accept these improvements to the design system decision? (y/n)"
   202→- If yes: Update content with improvements, then return to A/P/C menu
   203→- If no: Keep original content, then return to A/P/C menu
   204→
   205→#### If 'P' (Party Mode):
   206→
   207→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current design system choice
   208→- Process the collaborative design system insights that come back
   209→- Ask user: "Accept these changes to the design system decision? (y/n)"
   210→- If yes: Update content with improvements, then return to A/P/C menu
   211→- If no: Keep original content, then return to A/P/C menu
   212→
   213→#### If 'C' (Continue):
   214→
   215→- Append the final content to `{output_folder}/ux-design-specification.md`
   216→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6]`
   217→- Load `./step-07-defining-experience.md`
   218→
   219→## APPEND TO DOCUMENT:
   220→
   221→When user selects 'C', append the content directly to the document using the structure from step 6.
   222→
   223→## SUCCESS METRICS:
   224→
   225→✅ Design system options clearly presented and explained
   226→✅ Decision framework applied to project requirements
   227→✅ Specific design system chosen with clear rationale
   228→✅ Implementation approach planned
   229→✅ Customization strategy defined
   230→✅ A/P/C menu presented and handled correctly
   231→✅ Content properly appended to document when C selected
   232→
   233→## FAILURE MODES:
   234→
   235→❌ Not explaining design system concepts clearly
   236→❌ Rushing to recommendation without understanding requirements
   237→❌ Not considering technical constraints or team capabilities
   238→❌ Choosing design system without clear rationale
   239→❌ Not planning implementation approach
   240→❌ Not presenting A/P/C menu after content generation
   241→❌ Appending content without user selecting 'C'
   242→
   243→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   244→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   245→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   246→
   247→## NEXT STEP:
   248→
   249→After user selects 'C' and content is saved to document, load `./step-07-defining-experience.md` to define the core user interaction.
   250→
   251→Remember: Do NOT proceed to step-07 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   252→