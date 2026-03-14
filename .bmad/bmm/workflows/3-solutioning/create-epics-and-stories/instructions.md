     1→# Epic and Story Creation with Full Technical Context
     2→
     3→<critical>The workflow execution engine is governed by: {project-root}/.bmad/core/tasks/workflow.xml</critical>
     4→<critical>You MUST have already loaded and processed: {installed_path}/workflow.yaml</critical>
     5→<critical>PREREQUISITES: PRD.md AND Architecture.md MUST be completed before running this workflow</critical>
     6→<critical>UX Design.md is highly recommended if the product has user interfaces</critical>
     7→<critical>EVERY story must be completable by a single dev agent in one focused session</critical>
     8→<critical>⚠️ EPIC STRUCTURE PRINCIPLE: Each epic MUST deliver USER VALUE, not just technical capability. Epics are NOT organized by technical layers (database, API, frontend). Each epic should result in something USERS can actually use or benefit from. Exception: Foundation/setup stories at the start of first epic are acceptable.</critical>
     9→<critical>Communicate all responses in {communication_language} and adapt to {user_skill_level}</critical>
    10→<critical>Generate all documents in {document_output_language}</critical>
    11→<critical>LIVING DOCUMENT: Write to epics.md continuously as you work - never wait until the end</critical>
    12→<critical>Input documents specified in workflow.yaml input_file_patterns - workflow engine handles fuzzy matching, whole vs sharded document discovery automatically</critical>
    13→<critical>⚠️ ABSOLUTELY NO TIME ESTIMATES - NEVER mention hours, days, weeks, months, or ANY time-based predictions. AI has fundamentally changed development speed - what once took teams weeks/months can now be done by one person in hours. DO NOT give ANY time estimates whatsoever.</critical>
    14→<critical>⚠️ CHECKPOINT PROTOCOL: After EVERY <template-output> tag, you MUST follow workflow.xml substep 2c: SAVE content to file immediately → SHOW checkpoint separator (━━━━━━━━━━━━━━━━━━━━━━━) → DISPLAY generated content → PRESENT options [a]Advanced Elicitation/[c]Continue/[p]Party-Mode/[y]YOLO → WAIT for user response. Never batch saves or skip checkpoints.</critical>
    15→
    16→<workflow>
    17→
    18→<step n="0" goal="Validate prerequisites and load all context">
    19→<action>Welcome {user_name} to comprehensive epic and story creation</action>
    20→
    21→<action>**CRITICAL PREREQUISITE VALIDATION:**</action>
    22→
    23→<action>Verify required documents exist and are complete:
    24→
    25→1. **PRD.md** - Contains functional requirements (FRs) and product scope
    26→2. **Architecture.md** - Contains technical decisions, API contracts, data models
    27→3. **UX Design.md** (if UI exists) - Contains interaction patterns, mockups, user flows
    28→
    29→Missing any required document means this workflow cannot proceed successfully.</action>
    30→
    31→<check if="!prd_content">
    32→<output>❌ **PREREQUISITE FAILED: PRD.md not found**
    33→
    34→The PRD is required to define what functionality needs to be built.
    35→
    36→Please complete the PRD workflow first, then run this workflow again.</output>
    37→
    38→<exit workflow="Missing required PRD document"/>
    39→</check>
    40→
    41→<check if="!architecture_content">
    42→<output>❌ **PREREQUISITE FAILED: Architecture.md not found**
    43→
    44→The Architecture document is required to provide technical implementation context for stories.
    45→
    46→Please complete the Architecture workflow first, then run this workflow again.</output>
    47→
    48→<exit workflow="Missing required Architecture document"/>
    49→</check>
    50→
    51→<action>List the documents loaded</action>
    52→
    53→<action>**LOAD ALL CONTEXT DOCUMENTS:**</action>
    54→
    55→<action>Load and analyze PRD.md:
    56→
    57→Extract ALL functional requirements:
    58→
    59→- Complete FR inventory (FR1, FR2, FR3...)
    60→- Non-functional requirements and constraints
    61→- Project scope boundaries (MVP vs growth vs vision)
    62→- User types and their goals
    63→- Success criteria
    64→- Technical constraints
    65→- Compliance requirements
    66→
    67→**FR Inventory Creation:**
    68→List every functional requirement with description for coverage tracking.
    69→</action>
    70→
    71→<action>Load and analyze Architecture.md:
    72→
    73→Extract ALL technical implementation context relevant to the PRD functional requirements and project needs:
    74→
    75→Scan comprehensively for any technical details needed to create complete user stories, including but not limited to:
    76→
    77→- Technology stack decisions and framework choices
    78→- API design, contracts, and integration patterns
    79→- Data models, schemas, and relationships
    80→- Authentication, authorization, and security patterns
    81→- Performance requirements and scaling approaches
    82→- Error handling, logging, and monitoring strategies
    83→- Deployment architecture and infrastructure considerations
    84→- Any other technical decisions, patterns, or constraints that impact implementation
    85→
    86→Focus on extracting whatever technical context exists in the Architecture document that will be needed to create comprehensive, actionable user stories for all PRD requirements.
    87→</action>
    88→
    89→<action if="UX Design Exists">
    90→Load and analyze UX Design.md:
    91→
    92→Extract ALL user experience context relevant to the PRD functional requirements and project needs:
    93→
    94→Scan comprehensively for any user experience details needed to create complete user stories, including but not limited to:
    95→
    96→- User flows, journey patterns, and interaction design
    97→- Screen layouts, components, and visual specifications
    98→- Interaction patterns, behaviors, and micro-interactions
    99→- Responsive design and mobile-first considerations
   100→- Accessibility requirements and inclusive design patterns
   101→- Animations, transitions, and feedback mechanisms
   102→- Error states, validation patterns, and user guidance
   103→- Any other UX/UI decisions, patterns, or specifications that impact implementation
   104→
   105→Focus on extracting whatever user experience context exists in the UX document that will be needed to create comprehensive, actionable user stories for all PRD requirements.
   106→</action>
   107→
   108→<template-output>context_validation</template-output>
   109→<template-output>fr_inventory</template-output>
   110→</step>
   111→
   112→<step n="1" goal="Design epic structure with full technical context">
   113→<action>**STRATEGIC EPIC PLANNING WITH COMPLETE CONTEXT:**</action>
   114→
   115→<action>Now that you have ALL available context (PRD + Architecture + UX), design epics that deliver incremental user value while leveraging the technical design decisions.
   116→
   117→**EPIC DESIGN PRINCIPLES:**
   118→
   119→1. **User-Value First**: Each epic must enable users to accomplish something meaningful
   120→2. **Leverage Architecture**: Build upon the technical decisions already made
   121→3. **Incremental Delivery**: Each epic should be independently valuable
   122→4. **Logical Dependencies**: Dependencies should flow naturally, not artificially
   123→
   124→**USE YOUR FULL CONTEXT:**
   125→
   126→From PRD: Group related functional requirements that deliver user outcomes
   127→From Architecture: Respect technical boundaries and integration points
   128→From UX: Design around user journeys and interaction flows
   129→
   130→**VALID EPIC EXAMPLES:**
   131→
   132→✅ **CORRECT - User Value with Technical Context:**
   133→
   134→- Epic 1: Foundation Setup (infrastructure, deployment, core services)
   135→- Epic 2: User Authentication & Profile Management (register, login, profile management)
   136→- Epic 3: Content Creation & Management (create, edit, publish, organize content)
   137→- Epic 4: Content Discovery & Interaction (browse, search, share, comment)
   138→
   139→❌ **WRONG - Technical Layer Breakdown:**
   140→
   141→- Epic 1: Database Schema & Models
   142→- Epic 2: REST API Endpoints
   143→- Epic 3: Frontend Components
   144→- Epic 4: Authentication Service
   145→
   146→**PRESENT YOUR EPIC STRUCTURE:**
   147→
   148→For each proposed epic, provide:
   149→
   150→- **Epic Title**: Value-based, not technical
   151→- **User Value Statement**: What users can accomplish after this epic
   152→- **PRD Coverage**: Which FRs this epic addresses
   153→- **Technical Context**: How this leverages Architecture decisions
   154→- **UX Integration**: How this incorporates user experience patterns (if available)
   155→- **Dependencies**: What must come before (natural dependencies only)
   156→
   157→**FOUNDATION EPIC GUIDELINES:**
   158→
   159→For Epic 1, include technical foundation based on Architecture:
   160→
   161→- Project setup and build system
   162→- Core infrastructure and deployment pipeline
   163→- Database schema setup
   164→- Basic authentication foundation
   165→- API framework setup
   166→
   167→This enables all subsequent user-facing epics.
   168→</action>
   169→
   170→<template-output>epics_structure_plan</template-output>
   171→<template-output>epics_technical_context</template-output>
   172→</step>
   173→
   174→<step n="2" goal="Create detailed stories with complete implementation context" repeat="for-each-epic">
   175→<action>**EPIC {{N}} - COMPREHENSIVE STORY CREATION:**</action>
   176→
   177→<action>For Epic {{N}}: {{epic_title}}, create bite-sized stories that incorporate ALL available context.
   178→
   179→**STORY CREATION WITH FULL CONTEXT:**
   180→
   181→For each story, you now have the complete picture:
   182→
   183→- **WHAT to build** (from PRD FRs)
   184→- **HOW to build it** (from Architecture decisions)
   185→- **HOW users interact** (from UX patterns, if available)
   186→
   187→**TRANSFORM STRATEGIC REQUIREMENTS INTO TACTICAL IMPLEMENTATION:**
   188→
   189→PRD says: "Users can create accounts"
   190→Architecture says: "Use PostgreSQL with bcrypt hashing, JWT tokens, rate limiting"
   191→UX says: "Modal dialog with email/password fields, real-time validation, loading states"
   192→
   193→Your story becomes: Specific implementation details with exact acceptance criteria
   194→
   195→**STORY PATTERN FOR EACH EPIC {{N}}:**
   196→
   197→**Epic Goal:** {{epic_goal}}
   198→
   199→For each story M in Epic {{N}}:
   200→
   201→- **User Story**: As a [user type], I want [specific capability], So that [value/benefit]
   202→- **Acceptance Criteria**: BDD format with COMPLETE implementation details
   203→- **Technical Implementation**: Specific guidance from Architecture
   204→- **User Experience**: Exact interaction patterns from UX (if available)
   205→- **Prerequisites**: Only previous stories, never forward dependencies
   206→
   207→**DETAILED ACCEPTANCE CRITERIA GUIDELINES:**
   208→
   209→Include ALL implementation specifics:
   210→
   211→**From Architecture:**
   212→
   213→- Exact API endpoints and contracts
   214→- Database operations and validations
   215→- Authentication/authorization requirements
   216→- Error handling patterns
   217→- Performance requirements
   218→- Security considerations
   219→- Integration points with other systems
   220→
   221→**From UX (if available):**
   222→
   223→- Specific screen/page references
   224→- Interaction patterns and behaviors
   225→- Form validation rules and error messages
   226→- Responsive behavior
   227→- Accessibility requirements
   228→- Loading states and transitions
   229→- Success/error feedback patterns
   230→
   231→**From PRD:**
   232→
   233→- Business rules and constraints
   234→- User types and permissions
   235→- Compliance requirements
   236→- Success criteria
   237→
   238→**STORY SIZING PRINCIPLE:**
   239→
   240→Each story must be completable by a single dev agent in one focused session. If a story becomes too large, break it down further while maintaining user value.
   241→
   242→**EXAMPLE RICH STORY:**
   243→
   244→**Story:** User Registration with Email Verification
   245→
   246→As a new user, I want to create an account using my email address, So that I can access the platform's features.
   247→
   248→**Acceptance Criteria:**
   249→Given I am on the landing page
   250→When I click the "Sign Up" button
   251→Then the registration modal opens (UX Mockup 3.2)
   252→
   253→And I see email and password fields with proper labels
   254→And the email field validates RFC 5322 format in real-time
   255→And the password field shows strength meter (red→yellow→green)
   256→And I see "Password must be 8+ chars with 1 uppercase, 1 number, 1 special"
   257→
   258→When I submit valid registration data
   259→Then POST /api/v1/auth/register is called (Architecture section 4.1)
   260→And the user record is created in users table with bcrypt hash (Architecture 6.2)
   261→And a verification email is sent via SendGrid (Architecture 7.3)
   262→And I see "Check your email for verification link" message
   263→And I cannot log in until email is verified
   264→
   265→**Technical Notes:**
   266→
   267→- Use PostgreSQL users table (Architecture section 6.2)
   268→- Implement rate limiting: 3 attempts per hour per IP (Architecture 8.1)
   269→- Return JWT token on successful verification (Architecture 5.2)
   270→- Log registration events to audit_events table (Architecture 9.4)
   271→- Form validation follows UX Design patterns (UX section 4.1)
   272→
   273→**Prerequisites:** Epic 1.1 - Foundation Setup Complete
   274→</action>
   275→
   276→<action>**Generate all stories for Epic {{N}}**</action>
   277→<template-output>epic*title*{{N}}</template-output>
   278→<template-output>epic*goal*{{N}}</template-output>
   279→
   280→<action>For each story M in epic {{N}}, generate story content</action>
   281→<template-output>story*{{N}}*{{M}}</template-output>
   282→
   283→<action>**EPIC {{N}} COMPLETION REVIEW:**</action>
   284→
   285→<output>**Epic {{N}} Complete: {{epic_title}}**
   286→
   287→Stories Created: {{count}}
   288→
   289→**FR Coverage:** {{list of FRs covered by this epic}}
   290→
   291→**Technical Context Used:** {{Architecture sections referenced}}
   292→
   293→{{if ux_design_content}}
   294→**UX Patterns Incorporated:** {{UX sections referenced}}
   295→{{/if}}
   296→
   297→Ready for checkpoint validation.</output>
   298→
   299→<template-output>epic\_{{N}}\_complete</template-output>
   300→</step>
   301→
   302→<step n="3" goal="Final validation and coverage matrix">
   303→<action>**COMPREHENSIVE VALIDATION WITH FULL CONTEXT:**</action>
   304→
   305→<action>Review the complete epic and story breakdown for quality and completeness using ALL available context.
   306→
   307→**FR COVERAGE VALIDATION:**
   308→
   309→Create complete FR Coverage Matrix showing every PRD functional requirement mapped to specific stories:
   310→
   311→- **FR1:** [description] → Epic X, Story X.Y (with implementation details)
   312→- **FR2:** [description] → Epic Y, Story Y.A (with implementation details)
   313→- **FR3:** [description] → Epic Z, Story Z.B (with implementation details)
   314→- ...
   315→
   316→**CRITICAL VALIDATION:** Every single FR from the PRD must be covered by at least one story with complete acceptance criteria.
   317→
   318→**ARCHITECTURE INTEGRATION VALIDATION:**
   319→
   320→Verify that Architecture decisions are properly implemented:
   321→
   322→- All API endpoints from Architecture are covered in stories
   323→- Data models from Architecture are properly created and populated
   324→- Authentication/authorization patterns are consistently applied
   325→- Performance requirements are addressed in relevant stories
   326→- Security measures are implemented where required
   327→- Error handling follows Architecture patterns
   328→- Integration points between systems are properly handled
   329→
   330→**UX INTEGRATION VALIDATION** {{if ux_design_content}}:
   331→
   332→Verify that UX design patterns are properly implemented:
   333→
   334→- User flows follow the designed journey
   335→- Screen layouts and components match specifications
   336→- Interaction patterns work as designed
   337→- Responsive behavior matches breakpoints
   338→- Accessibility requirements are met
   339→- Error states and feedback patterns are implemented
   340→- Form validation follows UX guidelines
   341→- Loading states and transitions are implemented
   342→  {{/if}}
   343→
   344→**STORY QUALITY VALIDATION:**
   345→
   346→- All stories are sized for single dev agent completion
   347→- Acceptance criteria are specific and testable
   348→- Technical implementation guidance is clear
   349→- User experience details are incorporated
   350→- No forward dependencies exist
   351→- Epic sequence delivers incremental value
   352→- Foundation epic properly enables subsequent work
   353→
   354→**FINAL QUALITY CHECK:**
   355→
   356→Answer these critical questions:
   357→
   358→1. **User Value:** Does each epic deliver something users can actually do/use?
   359→2. **Completeness:** Are ALL PRD functional requirements covered?
   360→3. **Technical Soundness:** Do stories properly implement Architecture decisions?
   361→4. **User Experience:** {{if ux_design_content}} Do stories follow UX design patterns? {{/if}}
   362→5. **Implementation Ready:** Can dev agents implement these stories autonomously?
   363→   </action>
   364→
   365→<output>**✅ EPIC AND STORY CREATION COMPLETE**
   366→
   367→**Output Generated:** epics.md with comprehensive implementation details
   368→
   369→**Full Context Incorporated:**
   370→
   371→- ✅ PRD functional requirements and scope
   372→- ✅ Architecture technical decisions and contracts
   373→  {{if ux_design_content}}
   374→- ✅ UX Design interaction patterns and specifications
   375→  {{/if}}
   376→
   377→**FR Coverage:** {{count}} functional requirements mapped to {{story_count}} stories
   378→**Epic Structure:** {{epic_count}} epics delivering incremental user value
   379→
   380→**Ready for Phase 4:** Sprint Planning and Development Implementation
   381→</output>
   382→
   383→<template-output>final_validation</template-output>
   384→<template-output>fr_coverage_matrix</template-output>
   385→</step>
   386→
   387→</workflow>
   388→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
