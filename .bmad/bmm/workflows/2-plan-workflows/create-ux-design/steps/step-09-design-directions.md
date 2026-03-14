     1→# Step 9: Design Direction Mockups
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on generating and evaluating design direction variations
    12→- 🎯 COLLABORATIVE exploration, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating design direction content
    18→- 💾 Generate HTML visualizer for design directions
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper design insights
    27→- **P (Party Mode)**: Bring multiple perspectives to evaluate design directions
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
    40→- Visual foundation from step 8 provides design tokens
    41→- Core experience from step 7 informs layout and interaction design
    42→- Focus on exploring different visual design directions
    43→
    44→## YOUR TASK:
    45→
    46→Generate comprehensive design direction mockups showing different visual approaches for the product.
    47→
    48→## DESIGN DIRECTIONS SEQUENCE:
    49→
    50→### 1. Generate Design Direction Variations
    51→
    52→Create diverse visual explorations:
    53→"I'll generate 6-8 different design direction variations exploring:
    54→
    55→- Different layout approaches and information hierarchy
    56→- Various interaction patterns and visual weights
    57→- Alternative color applications from our foundation
    58→- Different density and spacing approaches
    59→- Various navigation and component arrangements
    60→
    61→Each mockup will show a complete vision for {{project_name}} with all our design decisions applied."
    62→
    63→### 2. Create HTML Design Direction Showcase
    64→
    65→Generate interactive visual exploration:
    66→"🎨 Design Direction Mockups Generated!
    67→
    68→I'm creating a comprehensive HTML design direction showcase at `{output_folder}/ux-design-directions.html`
    69→
    70→**What you'll see:**
    71→
    72→- 6-8 full-screen mockup variations
    73→- Interactive states and hover effects
    74→- Side-by-side comparison tools
    75→- Complete UI examples with real content
    76→- Responsive behavior demonstrations
    77→
    78→Each mockup represents a complete visual direction for your app's look and feel."
    79→
    80→### 3. Present Design Exploration Framework
    81→
    82→Guide evaluation criteria:
    83→"As you explore the design directions, look for:
    84→
    85→✅ **Layout Intuitiveness** - Which information hierarchy matches your priorities?
    86→✅ **Interaction Style** - Which interaction style fits your core experience?
    87→✅ **Visual Weight** - Which visual density feels right for your brand?
    88→✅ **Navigation Approach** - Which navigation pattern matches user expectations?
    89→✅ **Component Usage** - How well do the components support your user journeys?
    90→✅ **Brand Alignment** - Which direction best supports your emotional goals?
    91→
    92→Take your time exploring - this is a crucial decision that will guide all our design work!"
    93→
    94→### 4. Facilitate Design Direction Selection
    95→
    96→Help user choose or combine elements:
    97→"After exploring all the design directions:
    98→
    99→**Which approach resonates most with you?**
   100→
   101→- Pick a favorite direction as-is
   102→- Combine elements from multiple directions
   103→- Request modifications to any direction
   104→- Use one direction as a base and iterate
   105→
   106→**Tell me:**
   107→
   108→- Which layout feels most intuitive for your users?
   109→- Which visual weight matches your brand personality?
   110→- Which interaction style supports your core experience?
   111→- Are there elements from different directions you'd like to combine?"
   112→
   113→### 5. Document Design Direction Decision
   114→
   115→Capture the chosen approach:
   116→"Based on your exploration, I'm understanding your design direction preference:
   117→
   118→**Chosen Direction:** [Direction number or combination]
   119→**Key Elements:** [Specific elements you liked]
   120→**Modifications Needed:** [Any changes requested]
   121→**Rationale:** [Why this direction works for your product]
   122→
   123→This will become our design foundation moving forward. Are we ready to lock this in, or do you want to explore variations?"
   124→
   125→### 6. Generate Design Direction Content
   126→
   127→Prepare the content to append to the document:
   128→
   129→#### Content Structure:
   130→
   131→When saving to document, append these Level 2 and Level 3 sections:
   132→
   133→```markdown
   134→## Design Direction Decision
   135→
   136→### Design Directions Explored
   137→
   138→[Summary of design directions explored based on conversation]
   139→
   140→### Chosen Direction
   141→
   142→[Chosen design direction based on conversation]
   143→
   144→### Design Rationale
   145→
   146→[Rationale for design direction choice based on conversation]
   147→
   148→### Implementation Approach
   149→
   150→[Implementation approach based on chosen direction]
   151→```
   152→
   153→### 7. Present Content and Menu
   154→
   155→Show the generated design direction content and present choices:
   156→"I've documented our design direction decision for {{project_name}}. This visual approach will guide all our detailed design work.
   157→
   158→**Here's what I'll add to the document:**
   159→
   160→[Show the complete markdown content from step 6]
   161→
   162→**What would you like to do?**
   163→[A] Advanced Elicitation - Let's refine our design direction
   164→[P] Party Mode - Bring different perspectives on visual choices
   165→[C] Continue - Save this to the document and move to user journey flows
   166→
   167→### 8. Handle Menu Selection
   168→
   169→#### If 'A' (Advanced Elicitation):
   170→
   171→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current design direction content
   172→- Process the enhanced design insights that come back
   173→- Ask user: "Accept these improvements to the design direction? (y/n)"
   174→- If yes: Update content with improvements, then return to A/P/C menu
   175→- If no: Keep original content, then return to A/P/C menu
   176→
   177→#### If 'P' (Party Mode):
   178→
   179→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current design direction
   180→- Process the collaborative design insights that come back
   181→- Ask user: "Accept these changes to the design direction? (y/n)"
   182→- If yes: Update content with improvements, then return to A/P/C menu
   183→- If no: Keep original content, then return to A/P/C menu
   184→
   185→#### If 'C' (Continue):
   186→
   187→- Append the final content to `{output_folder}/ux-design-specification.md`
   188→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9]`
   189→- Load `./step-10-user-journeys.md`
   190→
   191→## APPEND TO DOCUMENT:
   192→
   193→When user selects 'C', append the content directly to the document using the structure from step 6.
   194→
   195→## SUCCESS METRICS:
   196→
   197→✅ Multiple design direction variations generated
   198→✅ HTML showcase created with interactive elements
   199→✅ Design evaluation criteria clearly established
   200→✅ User able to explore and compare directions effectively
   201→✅ Design direction decision made with clear rationale
   202→✅ A/P/C menu presented and handled correctly
   203→✅ Content properly appended to document when C selected
   204→
   205→## FAILURE MODES:
   206→
   207→❌ Not creating enough variation in design directions
   208→❌ Design directions not aligned with established foundation
   209→❌ Missing interactive elements in HTML showcase
   210→❌ Not providing clear evaluation criteria
   211→❌ Rushing decision without thorough exploration
   212→❌ Not presenting A/P/C menu after content generation
   213→❌ Appending content without user selecting 'C'
   214→
   215→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   216→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   217→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   218→
   219→## NEXT STEP:
   220→
   221→After user selects 'C' and content is saved to document, load `./step-10-user-journeys.md` to design user journey flows.
   222→
   223→Remember: Do NOT proceed to step-10 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   224→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
