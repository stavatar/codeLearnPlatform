     1→# Step 13: Responsive Design & Accessibility
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on responsive design strategy and accessibility compliance
    12→- 🎯 COLLABORATIVE strategy definition, not assumption-based design
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- ⚠️ Present A/P/C menu after generating responsive/accessibility content
    18→- 💾 ONLY save when user chooses C (Continue)
    19→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until C is selected
    21→
    22→## COLLABORATION MENUS (A/P/C):
    23→
    24→This step will generate content and present choices:
    25→
    26→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper responsive/accessibility insights
    27→- **P (Party Mode)**: Bring multiple perspectives to define responsive/accessibility strategy
    28→- **C (Continue)**: Save the content to the document and proceed to final step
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
    40→- Platform requirements from step 3 inform responsive design
    41→- Design direction from step 9 influences responsive layout choices
    42→- Focus on cross-device adaptation and accessibility compliance
    43→
    44→## YOUR TASK:
    45→
    46→Define responsive design strategy and accessibility requirements for the product.
    47→
    48→## RESPONSIVE & ACCESSIBILITY SEQUENCE:
    49→
    50→### 1. Define Responsive Strategy
    51→
    52→Establish how the design adapts across devices:
    53→"Let's define how {{project_name}} adapts across different screen sizes and devices.
    54→
    55→**Responsive Design Questions:**
    56→
    57→**Desktop Strategy:**
    58→
    59→- How should we use extra screen real estate?
    60→- Multi-column layouts, side navigation, or content density?
    61→- What desktop-specific features can we include?
    62→
    63→**Tablet Strategy:**
    64→
    65→- Should we use simplified layouts or touch-optimized interfaces?
    66→- How do gestures and touch interactions work on tablets?
    67→- What's the optimal information density for tablet screens?
    68→
    69→**Mobile Strategy:**
    70→
    71→- Bottom navigation or hamburger menu?
    72→- How do layouts collapse on small screens?
    73→- What's the most critical information to show mobile-first?"
    74→
    75→### 2. Establish Breakpoint Strategy
    76→
    77→Define when and how layouts change:
    78→"**Breakpoint Strategy:**
    79→We need to define screen size breakpoints where layouts adapt.
    80→
    81→**Common Breakpoints:**
    82→
    83→- Mobile: 320px - 767px
    84→- Tablet: 768px - 1023px
    85→- Desktop: 1024px+
    86→
    87→**For {{project_name}}, should we:**
    88→
    89→- Use standard breakpoints or custom ones?
    90→- Focus on mobile-first or desktop-first design?
    91→- Have specific breakpoints for your key use cases?"
    92→
    93→### 3. Design Accessibility Strategy
    94→
    95→Define accessibility requirements and compliance level:
    96→"**Accessibility Strategy:**
    97→What level of WCAG compliance does {{project_name}} need?
    98→
    99→**WCAG Levels:**
   100→
   101→- **Level A (Basic)** - Essential accessibility for legal compliance
   102→- **Level AA (Recommended)** - Industry standard for good UX
   103→- **Level AAA (Highest)** - Exceptional accessibility (rarely needed)
   104→
   105→**Based on your product:**
   106→
   107→- [Recommendation based on user base, legal requirements, etc.]
   108→
   109→**Key Accessibility Considerations:**
   110→
   111→- Color contrast ratios (4.5:1 for normal text)
   112→- Keyboard navigation support
   113→- Screen reader compatibility
   114→- Touch target sizes (minimum 44x44px)
   115→- Focus indicators and skip links"
   116→
   117→### 4. Define Testing Strategy
   118→
   119→Plan how to ensure responsive design and accessibility:
   120→"**Testing Strategy:**
   121→
   122→**Responsive Testing:**
   123→
   124→- Device testing on actual phones/tablets
   125→- Browser testing across Chrome, Firefox, Safari, Edge
   126→- Real device network performance testing
   127→
   128→**Accessibility Testing:**
   129→
   130→- Automated accessibility testing tools
   131→- Screen reader testing (VoiceOver, NVDA, JAWS)
   132→- Keyboard-only navigation testing
   133→- Color blindness simulation testing
   134→
   135→**User Testing:**
   136→
   137→- Include users with disabilities in testing
   138→- Test with diverse assistive technologies
   139→- Validate with actual target devices"
   140→
   141→### 5. Document Implementation Guidelines
   142→
   143→Create specific guidelines for developers:
   144→"**Implementation Guidelines:**
   145→
   146→**Responsive Development:**
   147→
   148→- Use relative units (rem, %, vw, vh) over fixed pixels
   149→- Implement mobile-first media queries
   150→- Test touch targets and gesture areas
   151→- Optimize images and assets for different devices
   152→
   153→**Accessibility Development:**
   154→
   155→- Semantic HTML structure
   156→- ARIA labels and roles
   157→- Keyboard navigation implementation
   158→- Focus management and skip links
   159→- High contrast mode support"
   160→
   161→### 6. Generate Responsive & Accessibility Content
   162→
   163→Prepare the content to append to the document:
   164→
   165→#### Content Structure:
   166→
   167→When saving to document, append these Level 2 and Level 3 sections:
   168→
   169→```markdown
   170→## Responsive Design & Accessibility
   171→
   172→### Responsive Strategy
   173→
   174→[Responsive strategy based on conversation]
   175→
   176→### Breakpoint Strategy
   177→
   178→[Breakpoint strategy based on conversation]
   179→
   180→### Accessibility Strategy
   181→
   182→[Accessibility strategy based on conversation]
   183→
   184→### Testing Strategy
   185→
   186→[Testing strategy based on conversation]
   187→
   188→### Implementation Guidelines
   189→
   190→[Implementation guidelines based on conversation]
   191→```
   192→
   193→### 7. Present Content and Menu
   194→
   195→Show the generated responsive and accessibility content and present choices:
   196→"I've defined the responsive design and accessibility strategy for {{project_name}}. This ensures your product works beautifully across all devices and is accessible to all users.
   197→
   198→**Here's what I'll add to the document:**
   199→
   200→[Show the complete markdown content from step 6]
   201→
   202→**What would you like to do?**
   203→[A] Advanced Elicitation - Let's refine our responsive/accessibility strategy
   204→[P] Party Mode - Bring different perspectives on inclusive design
   205→[C] Continue - Save this to the document and complete the workflow
   206→
   207→### 8. Handle Menu Selection
   208→
   209→#### If 'A' (Advanced Elicitation):
   210→
   211→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current responsive/accessibility content
   212→- Process the enhanced insights that come back
   213→- Ask user: "Accept these improvements to the responsive/accessibility strategy? (y/n)"
   214→- If yes: Update content with improvements, then return to A/P/C menu
   215→- If no: Keep original content, then return to A/P/C menu
   216→
   217→#### If 'P' (Party Mode):
   218→
   219→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current responsive/accessibility strategy
   220→- Process the collaborative insights that come back
   221→- Ask user: "Accept these changes to the responsive/accessibility strategy? (y/n)"
   222→- If yes: Update content with improvements, then return to A/P/C menu
   223→- If no: Keep original content, then return to A/P/C menu
   224→
   225→#### If 'C' (Continue):
   226→
   227→- Append the final content to `{output_folder}/ux-design-specification.md`
   228→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]`
   229→- Load `./step-14-complete.md`
   230→
   231→## APPEND TO DOCUMENT:
   232→
   233→When user selects 'C', append the content directly to the document using the structure from step 6.
   234→
   235→## SUCCESS METRICS:
   236→
   237→✅ Responsive strategy clearly defined for all device types
   238→✅ Appropriate breakpoint strategy established
   239→✅ Accessibility requirements determined and documented
   240→✅ Comprehensive testing strategy planned
   241→✅ Implementation guidelines provided for development team
   242→✅ A/P/C menu presented and handled correctly
   243→✅ Content properly appended to document when C selected
   244→
   245→## FAILURE MODES:
   246→
   247→❌ Not considering all device types and screen sizes
   248→❌ Accessibility requirements not properly researched
   249→❌ Testing strategy not comprehensive enough
   250→❌ Implementation guidelines too generic or unclear
   251→❌ Not addressing specific accessibility challenges for your product
   252→❌ Not presenting A/P/C menu after content generation
   253→❌ Appending content without user selecting 'C'
   254→
   255→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   256→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   257→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   258→
   259→## NEXT STEP:
   260→
   261→After user selects 'C' and content is saved to document, load `./step-14-complete.md` to finalize the UX design workflow.
   262→
   263→Remember: Do NOT proceed to step-14 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   264→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
