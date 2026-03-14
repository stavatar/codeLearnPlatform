     1→# Step 8: Visual Foundation
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on establishing visual design foundation (colors, typography, spacing)
    12→- 🎯 COLLABORATIVE discovery, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating visual foundation content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper visual insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define visual foundation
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
    40→- Design system choice from step 6 provides component foundation
    41→- Emotional response goals from step 4 inform visual decisions
    42→- Focus on colors, typography, spacing, and layout foundation
    43→
    44→## YOUR TASK:
    45→
    46→Establish the visual design foundation including color themes, typography, and spacing systems.
    47→
    48→## VISUAL FOUNDATION SEQUENCE:
    49→
    50→### 1. Brand Guidelines Assessment
    51→
    52→Check for existing brand requirements:
    53→"Do you have existing brand guidelines or a specific color palette I should follow? (y/n)
    54→
    55→If yes, I'll extract and document your brand colors and create semantic color mappings.
    56→If no, I'll generate theme options based on your project's personality and emotional goals from our earlier discussion."
    57→
    58→### 2. Generate Color Theme Options (If no brand guidelines)
    59→
    60→Create visual exploration opportunities:
    61→"If no existing brand guidelines, I'll create a color theme visualizer to help you explore options.
    62→
    63→🎨 I can generate comprehensive HTML color theme visualizers with multiple theme options, complete UI examples, and the ability to see how colors work in real interface contexts.
    64→
    65→This will help you make an informed decision about the visual direction for {{project_name}}."
    66→
    67→### 3. Define Typography System
    68→
    69→Establish the typographic foundation:
    70→"**Typography Questions:**
    71→
    72→- What should the overall tone feel like? (Professional, friendly, modern, classic?)
    73→- How much text content will users read? (Headings only? Long-form content?)
    74→- Any accessibility requirements for font sizes or contrast?
    75→- Any brand fonts we must use?
    76→
    77→**Typography Strategy:**
    78→
    79→- Choose primary and secondary typefaces
    80→- Establish type scale (h1, h2, h3, body, etc.)
    81→- Define line heights and spacing relationships
    82→- Consider readability and accessibility"
    83→
    84→### 4. Establish Spacing and Layout Foundation
    85→
    86→Define the structural foundation:
    87→"**Spacing and Layout Foundation:**
    88→
    89→- How should the overall layout feel? (Dense and efficient? Airy and spacious?)
    90→- What spacing unit should we use? (4px, 8px, 12px base?)
    91→- How much white space should be between elements?
    92→- Should we use a grid system? If so, what column structure?
    93→
    94→**Layout Principles:**
    95→
    96→- [Layout principle 1 based on product type]
    97→- [Layout principle 2 based on user needs]
    98→- [Layout principle 3 based on platform requirements]"
    99→
   100→### 5. Create Visual Foundation Strategy
   101→
   102→Synthesize all visual decisions:
   103→"**Visual Foundation Strategy:**
   104→
   105→**Color System:**
   106→
   107→- [Color strategy based on brand guidelines or generated themes]
   108→- Semantic color mapping (primary, secondary, success, warning, error, etc.)
   109→- Accessibility compliance (contrast ratios)
   110→
   111→**Typography System:**
   112→
   113→- [Typography strategy based on content needs and tone]
   114→- Type scale and hierarchy
   115→- Font pairing rationale
   116→
   117→**Spacing & Layout:**
   118→
   119→- [Spacing strategy based on content density and platform]
   120→- Grid system approach
   121→- Component spacing relationships
   122→
   123→This foundation will ensure consistency across all our design decisions."
   124→
   125→### 6. Generate Visual Foundation Content
   126→
   127→Prepare the content to append to the document:
   128→
   129→#### Content Structure:
   130→
   131→When saving to document, append these Level 2 and Level 3 sections:
   132→
   133→```markdown
   134→## Visual Design Foundation
   135→
   136→### Color System
   137→
   138→[Color system strategy based on conversation]
   139→
   140→### Typography System
   141→
   142→[Typography system strategy based on conversation]
   143→
   144→### Spacing & Layout Foundation
   145→
   146→[Spacing and layout foundation based on conversation]
   147→
   148→### Accessibility Considerations
   149→
   150→[Accessibility considerations based on conversation]
   151→```
   152→
   153→### 7. Present Content and Menu
   154→
   155→Show the generated visual foundation content and present choices:
   156→"I've established the visual design foundation for {{project_name}}. This provides the building blocks for consistent, beautiful design.
   157→
   158→**Here's what I'll add to the document:**
   159→
   160→[Show the complete markdown content from step 6]
   161→
   162→**What would you like to do?**
   163→[A] Advanced Elicitation - Let's refine our visual foundation
   164→[P] Party Mode - Bring design perspectives on visual choices
   165→[C] Continue - Save this to the document and move to design directions
   166→
   167→### 8. Handle Menu Selection
   168→
   169→#### If 'A' (Advanced Elicitation):
   170→
   171→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current visual foundation content
   172→- Process the enhanced visual insights that come back
   173→- Ask user: "Accept these improvements to the visual foundation? (y/n)"
   174→- If yes: Update content with improvements, then return to A/P/C menu
   175→- If no: Keep original content, then return to A/P/C menu
   176→
   177→#### If 'P' (Party Mode):
   178→
   179→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current visual foundation
   180→- Process the collaborative visual insights that come back
   181→- Ask user: "Accept these changes to the visual foundation? (y/n)"
   182→- If yes: Update content with improvements, then return to A/P/C menu
   183→- If no: Keep original content, then return to A/P/C menu
   184→
   185→#### If 'C' (Continue):
   186→
   187→- Append the final content to `{output_folder}/ux-design-specification.md`
   188→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]`
   189→- Load `./step-09-design-directions.md`
   190→
   191→## APPEND TO DOCUMENT:
   192→
   193→When user selects 'C', append the content directly to the document using the structure from step 6.
   194→
   195→## SUCCESS METRICS:
   196→
   197→✅ Brand guidelines assessed and incorporated if available
   198→✅ Color system established with accessibility consideration
   199→✅ Typography system defined with appropriate hierarchy
   200→✅ Spacing and layout foundation created
   201→✅ Visual foundation strategy documented
   202→✅ A/P/C menu presented and handled correctly
   203→✅ Content properly appended to document when C selected
   204→
   205→## FAILURE MODES:
   206→
   207→❌ Not checking for existing brand guidelines first
   208→❌ Color palette not aligned with emotional goals
   209→❌ Typography not suitable for content type or readability needs
   210→❌ Spacing system not appropriate for content density
   211→❌ Missing accessibility considerations
   212→❌ Not presenting A/P/C menu after content generation
   213→❌ Appending content without user selecting 'C'
   214→
   215→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   216→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   217→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   218→
   219→## NEXT STEP:
   220→
   221→After user selects 'C' and content is saved to document, load `./step-09-design-directions.md` to generate design direction mockups.
   222→
   223→Remember: Do NOT proceed to step-09 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   224→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
