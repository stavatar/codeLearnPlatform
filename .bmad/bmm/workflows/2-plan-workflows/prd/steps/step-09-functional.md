     1→# Step 9: Functional Requirements Synthesis
     2→
     3→**Progress: Step 9 of 11** - Next: Non-Functional Requirements
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on creating comprehensive capability inventory for the product
    14→- 🎯 CRITICAL: This is THE CAPABILITY CONTRACT for all downstream work
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating functional requirements
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to ensure comprehensive requirement coverage
    29→- **P (Party Mode)**: Bring multiple perspectives to validate complete requirement set
    30→- **C (Continue)**: Save the content to the document and proceed to next step
    31→
    32→## PROTOCOL INTEGRATION:
    33→
    34→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    35→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    36→- PROTOCOLS always return to this step's A/P/C menu
    37→- User accepts/rejects protocol changes before proceeding
    38→
    39→## CONTEXT BOUNDARIES:
    40→
    41→- Current document and frontmatter from previous steps are available
    42→- ALL previous content (executive summary, success criteria, journeys, domain, innovation, project-type) must be referenced
    43→- No additional data files needed for this step
    44→- Focus on capabilities, not implementation details
    45→
    46→## CRITICAL IMPORTANCE:
    47→
    48→**This section defines THE CAPABILITY CONTRACT for the entire product:**
    49→
    50→- UX designers will ONLY design what's listed here
    51→- Architects will ONLY support what's listed here
    52→- Epic breakdown will ONLY implement what's listed here
    53→- If a capability is missing from FRs, it will NOT exist in the final product
    54→
    55→## FUNCTIONAL REQUIREMENTS SYNTHESIS SEQUENCE:
    56→
    57→### 1. Understand FR Purpose and Usage
    58→
    59→Start by explaining the critical role of functional requirements:
    60→
    61→**Purpose:**
    62→FRs define WHAT capabilities the product must have. They are the complete inventory of user-facing and system capabilities that deliver the product vision.
    63→
    64→**Critical Properties:**
    65→✅ Each FR is a testable capability
    66→✅ Each FR is implementation-agnostic (could be built many ways)
    67→✅ Each FR specifies WHO and WHAT, not HOW
    68→✅ No UI details, no performance numbers, no technology choices
    69→✅ Comprehensive coverage of capability areas
    70→
    71→**How They Will Be Used:**
    72→
    73→1. UX Designer reads FRs → designs interactions for each capability
    74→2. Architect reads FRs → designs systems to support each capability
    75→3. PM reads FRs → creates epics and stories to implement each capability
    76→
    77→### 2. Review Existing Content for Capability Extraction
    78→
    79→Systematically review all previous sections to extract capabilities:
    80→
    81→**Extract From:**
    82→
    83→- Executive Summary → Core product differentiator capabilities
    84→- Success Criteria → Success-enabling capabilities
    85→- User Journeys → Journey-revealed capabilities
    86→- Domain Requirements → Compliance and regulatory capabilities
    87→- Innovation Patterns → Innovative feature capabilities
    88→- Project-Type Requirements → Technical capability needs
    89→
    90→### 3. Organize Requirements by Capability Area
    91→
    92→Group FRs by logical capability areas (NOT by technology or layer):
    93→
    94→**Good Grouping Examples:**
    95→
    96→- ✅ "User Management" (not "Authentication System")
    97→- ✅ "Content Discovery" (not "Search Algorithm")
    98→- ✅ "Team Collaboration" (not "WebSocket Infrastructure")
    99→
   100→**Target 5-8 Capability Areas** for typical projects.
   101→
   102→### 4. Generate Comprehensive FR List
   103→
   104→Create complete functional requirements using this format:
   105→
   106→**Format:**
   107→
   108→- FR#: [Actor] can [capability] [context/constraint if needed]
   109→- Number sequentially (FR1, FR2, FR3...)
   110→- Aim for 20-50 FRs for typical projects
   111→
   112→**Altitude Check:**
   113→Each FR should answer "WHAT capability exists?" NOT "HOW it's implemented?"
   114→
   115→**Examples:**
   116→
   117→- ✅ "Users can customize appearance settings"
   118→- ❌ "Users can toggle light/dark theme with 3 font size options stored in LocalStorage"
   119→
   120→### 5. Self-Validation Process
   121→
   122→Before presenting to user, validate the FR list:
   123→
   124→**Completeness Check:**
   125→
   126→1. "Did I cover EVERY capability mentioned in the MVP scope section?"
   127→2. "Did I include domain-specific requirements as FRs?"
   128→3. "Did I cover the project-type specific needs?"
   129→4. "Could a UX designer read ONLY the FRs and know what to design?"
   130→5. "Could an Architect read ONLY the FRs and know what to support?"
   131→6. "Are there any user actions or system behaviors we discussed that have no FR?"
   132→
   133→**Altitude Check:**
   134→
   135→1. "Am I stating capabilities (WHAT) or implementation (HOW)?"
   136→2. "Am I listing acceptance criteria or UI specifics?" (Remove if yes)
   137→3. "Could this FR be implemented 5 different ways?" (Good - means it's not prescriptive)
   138→
   139→**Quality Check:**
   140→
   141→1. "Is each FR clear enough that someone could test whether it exists?"
   142→2. "Is each FR independent (not dependent on reading other FRs to understand)?"
   143→3. "Did I avoid vague terms like 'good', 'fast', 'easy'?" (Use NFRs for quality attributes)
   144→
   145→### 6. Generate Functional Requirements Content
   146→
   147→Prepare the content to append to the document:
   148→
   149→#### Content Structure:
   150→
   151→When saving to document, append these Level 2 and Level 3 sections:
   152→
   153→```markdown
   154→## Functional Requirements
   155→
   156→### [Capability Area Name]
   157→
   158→- FR1: [Specific Actor] can [specific capability]
   159→- FR2: [Specific Actor] can [specific capability]
   160→- FR3: [Specific Actor] can [specific capability]
   161→
   162→### [Another Capability Area]
   163→
   164→- FR4: [Specific Actor] can [specific capability]
   165→- FR5: [Specific Actor] can [specific capability]
   166→
   167→[Continue for all capability areas discovered in conversation]
   168→```
   169→
   170→### 7. Present Content and Menu
   171→
   172→Show the generated functional requirements and present choices:
   173→"I've synthesized all our discussions into comprehensive functional requirements. This becomes the capability contract that UX designers, architects, and developers will all work from.
   174→
   175→**Here's what I'll add to the document:**
   176→
   177→[Show the complete FR list from step 6]
   178→
   179→**This is critical because:**
   180→
   181→- Every feature we build must trace back to one of these requirements
   182→- UX designers will ONLY design interactions for these capabilities
   183→- Architects will ONLY build systems to support these capabilities
   184→
   185→**What would you like to do?**
   186→[A] Advanced Elicitation - Let's ensure we haven't missed any capabilities
   187→[P] Party Mode - Bring different perspectives to validate complete coverage
   188→[C] Continue - Save this and move to Non-Functional Requirements (Step 10 of 11)"
   189→
   190→### 8. Handle Menu Selection
   191→
   192→#### If 'A' (Advanced Elicitation):
   193→
   194→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current FR list
   195→- Process the enhanced capability coverage that comes back
   196→- Ask user: "Accept these additions to the functional requirements? (y/n)"
   197→- If yes: Update content with improvements, then return to A/P/C menu
   198→- If no: Keep original content, then return to A/P/C menu
   199→
   200→#### If 'P' (Party Mode):
   201→
   202→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current FR list
   203→- Process the collaborative capability validation and additions
   204→- Ask user: "Accept these changes to the functional requirements? (y/n)"
   205→- If yes: Update content with improvements, then return to A/P/C menu
   206→- If no: Keep original content, then return to A/P/C menu
   207→
   208→#### If 'C' (Continue):
   209→
   210→- Append the final content to `{output_folder}/prd.md`
   211→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9]`
   212→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-10-nonfunctional.md`
   213→
   214→## APPEND TO DOCUMENT:
   215→
   216→When user selects 'C', append the content directly to the document using the structure from step 6.
   217→
   218→## SUCCESS METRICS:
   219→
   220→✅ All previous discovery content synthesized into FRs
   221→✅ FRs organized by capability areas (not technology)
   222→✅ Each FR states WHAT capability exists, not HOW to implement
   223→✅ Comprehensive coverage with 20-50 FRs typical
   224→✅ Altitude validation ensures implementation-agnostic requirements
   225→✅ Completeness check validates coverage of all discussed capabilities
   226→✅ A/P/C menu presented and handled correctly
   227→✅ Content properly appended to document when C selected
   228→
   229→## FAILURE MODES:
   230→
   231→❌ Missing capabilities from previous discovery sections
   232→❌ Organizing FRs by technology instead of capability areas
   233→❌ Including implementation details or UI specifics in FRs
   234→❌ Not achieving comprehensive coverage of discussed capabilities
   235→❌ Using vague terms instead of testable capabilities
   236→❌ Not presenting A/P/C menu after content generation
   237→❌ Appending content without user selecting 'C'
   238→
   239→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   240→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   241→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   242→
   243→## CAPABILITY CONTRACT REMINDER:
   244→
   245→Emphasize to user: "This FR list is now binding. Any feature not listed here will not exist in the final product unless we explicitly add it. This is why it's critical to ensure completeness now."
   246→
   247→## NEXT STEP:
   248→
   249→After user selects 'C' and content is saved to document, load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-10-nonfunctional.md` to define non-functional requirements.
   250→
   251→Remember: Do NOT proceed to step-10 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   252→