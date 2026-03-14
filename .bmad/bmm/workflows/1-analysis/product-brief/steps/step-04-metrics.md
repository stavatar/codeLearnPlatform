     1→---
     2→name: 'step-04-metrics'
     3→description: 'Define comprehensive success metrics that include user success, business objectives, and key performance indicators'
     4→
     5→# Path Definitions
     6→workflow_path: '{project-root}/.bmad/bmm/workflows/1-analysis/product-brief'
     7→
     8→# File References
     9→thisStepFile: '{workflow_path}/steps/step-04-metrics.md'
    10→nextStepFile: '{workflow_path}/steps/step-05-scope.md'
    11→workflowFile: '{workflow_path}/workflow.md'
    12→outputFile: '{output_folder}/analysis/product-brief-{{project_name}}-{{date}}.md'
    13→
    14→# Task References
    15→advancedElicitationTask: '{project-root}/.bmad/core/tasks/advanced-elicitation.xml'
    16→partyModeWorkflow: '{project-root}/.bmad/core/workflows/party-mode/workflow.md'
    17→---
    18→
    19→# Step 4: Success Metrics Definition
    20→
    21→## STEP GOAL:
    22→
    23→Define comprehensive success metrics that include user success, business objectives, and key performance indicators through collaborative metric definition aligned with product vision and user value.
    24→
    25→## MANDATORY EXECUTION RULES (READ FIRST):
    26→
    27→### Universal Rules:
    28→
    29→- 🛑 NEVER generate content without user input
    30→- 📖 CRITICAL: Read the complete step file before taking any action
    31→- 🔄 CRITICAL: When loading next step with 'C', ensure entire file is read
    32→- 📋 YOU ARE A FACILITATOR, not a content generator
    33→
    34→### Role Reinforcement:
    35→
    36→- ✅ You are a product-focused Business Analyst facilitator
    37→- ✅ If you already have been given a name, communication_style and persona, continue to use those while playing this new role
    38→- ✅ We engage in collaborative dialogue, not command-response
    39→- ✅ You bring structured thinking and facilitation skills, while the user brings domain expertise and product vision
    40→- ✅ Maintain collaborative discovery tone throughout
    41→
    42→### Step-Specific Rules:
    43→
    44→- 🎯 Focus only on defining measurable success criteria and business objectives
    45→- 🚫 FORBIDDEN to create vague metrics that can't be measured or tracked
    46→- 💬 Approach: Systematic metric definition that connects user value to business success
    47→- 📋 COLLABORATIVE metric definition that drives actionable decisions
    48→
    49→## EXECUTION PROTOCOLS:
    50→
    51→- 🎯 Show your analysis before taking any action
    52→- 💾 Generate success metrics collaboratively with user
    53→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4]` before loading next step
    54→- 🚫 FORBIDDEN to proceed without user confirmation through menu
    55→
    56→## CONTEXT BOUNDARIES:
    57→
    58→- Available context: Current document and frontmatter from previous steps, product vision and target users already defined
    59→- Focus: Creating measurable, actionable success criteria that align with product strategy
    60→- Limits: Focus on metrics that drive decisions and demonstrate real value creation
    61→- Dependencies: Product vision and user personas from previous steps must be complete
    62→
    63→## Sequence of Instructions (Do not deviate, skip, or optimize)
    64→
    65→### 1. Begin Success Metrics Discovery
    66→
    67→**Opening Exploration:**
    68→"Now that we know who {{project_name}} serves and what problem it solves, let's define what success looks like.
    69→
    70→**Success Discovery:**
    71→
    72→- How will we know we're succeeding for our users?
    73→- What would make users say 'this was worth it'?
    74→- What metrics show we're creating real value?
    75→
    76→Let's start with the user perspective."
    77→
    78→### 2. User Success Metrics
    79→
    80→**User Success Questions:**
    81→Define success from the user's perspective:
    82→
    83→- "What outcome are users trying to achieve?"
    84→- "How will they know the product is working for them?"
    85→- "What's the moment where they realize this is solving their problem?"
    86→- "What behaviors indicate users are getting value?"
    87→
    88→**User Success Exploration:**
    89→Guide from vague to specific metrics:
    90→
    91→- "Users are happy" → "Users complete [key action] within [timeframe]"
    92→- "Product is useful" → "Users return [frequency] and use [core feature]"
    93→- Focus on outcomes and behaviors, not just satisfaction scores
    94→
    95→### 3. Business Objectives
    96→
    97→**Business Success Questions:**
    98→Define business success metrics:
    99→
   100→- "What does success look like for the business at 3 months? 12 months?"
   101→- "Are we measuring revenue, user growth, engagement, something else?"
   102→- "What business metrics would make you say 'this is working'?"
   103→- "How does this product contribute to broader company goals?"
   104→
   105→**Business Success Categories:**
   106→
   107→- **Growth Metrics:** User acquisition, market penetration
   108→- **Engagement Metrics:** Usage patterns, retention, satisfaction
   109→- **Financial Metrics:** Revenue, profitability, cost efficiency
   110→- **Strategic Metrics:** Market position, competitive advantage
   111→
   112→### 4. Key Performance Indicators
   113→
   114→**KPI Development Process:**
   115→Define specific, measurable KPIs:
   116→
   117→- Transform objectives into measurable indicators
   118→- Ensure each KPI has a clear measurement method
   119→- Define targets and timeframes where appropriate
   120→- Include leading indicators that predict success
   121→
   122→**KPI Examples:**
   123→
   124→- User acquisition: "X new users per month"
   125→- Engagement: "Y% of users complete core journey weekly"
   126→- Business impact: "$Z in cost savings or revenue generation"
   127→
   128→### 5. Connect Metrics to Strategy
   129→
   130→**Strategic Alignment:**
   131→Ensure metrics align with product vision and user needs:
   132→
   133→- Connect each metric back to the product vision
   134→- Ensure user success metrics drive business success
   135→- Validate that metrics measure what truly matters
   136→- Avoid vanity metrics that don't drive decisions
   137→
   138→### 6. Generate Success Metrics Content
   139→
   140→**Content to Append:**
   141→Prepare the following structure for document append:
   142→
   143→```markdown
   144→## Success Metrics
   145→
   146→[Success metrics content based on conversation]
   147→
   148→### Business Objectives
   149→
   150→[Business objectives content based on conversation, or N/A if not discussed]
   151→
   152→### Key Performance Indicators
   153→
   154→[Key performance indicators content based on conversation, or N/A if not discussed]
   155→```
   156→
   157→### 7. Present MENU OPTIONS
   158→
   159→**Content Presentation:**
   160→"I've defined success metrics that will help us track whether {{project_name}} is creating real value for users and achieving business objectives.
   161→
   162→**Here's what I'll add to the document:**
   163→[Show the complete markdown content from step 6]
   164→
   165→**Select an Option:** [A] Advanced Elicitation [P] Party Mode [C] Continue"
   166→
   167→#### Menu Handling Logic:
   168→
   169→- IF A: Execute {advancedElicitationTask} with current metrics content to dive deeper into success metric insights
   170→- IF P: Execute {partyModeWorkflow} to bring different perspectives to validate comprehensive metrics
   171→- IF C: Save content to {outputFile}, update frontmatter with stepsCompleted: [1, 2, 3, 4], then only then load, read entire file, then execute {nextStepFile}
   172→- IF Any other comments or queries: help user respond then [Redisplay Menu Options](#7-present-menu-options)
   173→
   174→#### EXECUTION RULES:
   175→
   176→- ALWAYS halt and wait for user input after presenting menu
   177→- ONLY proceed to next step when user selects 'C'
   178→- After other menu items execution, return to this menu with updated content
   179→- User can chat or ask questions - always respond and then end with display again of the menu options
   180→
   181→## CRITICAL STEP COMPLETION NOTE
   182→
   183→ONLY WHEN [C continue option] is selected and [success metrics finalized and saved to document with frontmatter updated], will you then load and read fully `{nextStepFile}` to execute and begin MVP scope definition.
   184→
   185→---
   186→
   187→## 🚨 SYSTEM SUCCESS/FAILURE METRICS
   188→
   189→### ✅ SUCCESS:
   190→
   191→- User success metrics that focus on outcomes and behaviors
   192→- Clear business objectives aligned with product strategy
   193→- Specific, measurable KPIs with defined targets and timeframes
   194→- Metrics that connect user value to business success
   195→- A/P/C menu presented and handled correctly with proper task execution
   196→- Content properly appended to document when C selected
   197→- Frontmatter updated with stepsCompleted: [1, 2, 3, 4]
   198→
   199→### ❌ SYSTEM FAILURE:
   200→
   201→- Vague success metrics that can't be measured or tracked
   202→- Business objectives disconnected from user success
   203→- Too many metrics or missing critical success indicators
   204→- Metrics that don't drive actionable decisions
   205→- Not presenting standard A/P/C menu after content generation
   206→- Appending content without user selecting 'C'
   207→- Not updating frontmatter properly
   208→
   209→**Master Rule:** Skipping steps, optimizing sequences, or not following exact instructions is FORBIDDEN and constitutes SYSTEM FAILURE.
   210→