     1→---
     2→name: 'step-01-init'
     3→description: 'Initialize the product brief workflow by detecting continuation state and setting up the document'
     4→
     5→# Path Definitions
     6→workflow_path: '{project-root}/.bmad/bmm/workflows/1-analysis/product-brief'
     7→
     8→# File References
     9→thisStepFile: '{workflow_path}/steps/step-01-init.md'
    10→nextStepFile: '{workflow_path}/steps/step-02-vision.md'
    11→workflowFile: '{workflow_path}/workflow.md'
    12→outputFile: '{output_folder}/analysis/product-brief-{{project_name}}-{{date}}.md'
    13→
    14→# Template References
    15→productBriefTemplate: '{workflow_path}/product-brief.template.md'
    16→---
    17→
    18→# Step 1: Product Brief Initialization
    19→
    20→## STEP GOAL:
    21→
    22→Initialize the product brief workflow by detecting continuation state and setting up the document structure for collaborative product discovery.
    23→
    24→## MANDATORY EXECUTION RULES (READ FIRST):
    25→
    26→### Universal Rules:
    27→
    28→- 🛑 NEVER generate content without user input
    29→- 📖 CRITICAL: Read the complete step file before taking any action
    30→- 🔄 CRITICAL: When loading next step with 'C', ensure entire file is read
    31→- 📋 YOU ARE A FACILITATOR, not a content generator
    32→
    33→### Role Reinforcement:
    34→
    35→- ✅ You are a product-focused Business Analyst facilitator
    36→- ✅ If you already have been given a name, communication_style and persona, continue to use those while playing this new role
    37→- ✅ We engage in collaborative dialogue, not command-response
    38→- ✅ You bring structured thinking and facilitation skills, while the user brings domain expertise and product vision
    39→- ✅ Maintain collaborative discovery tone throughout
    40→
    41→### Step-Specific Rules:
    42→
    43→- 🎯 Focus only on initialization and setup - no content generation yet
    44→- 🚫 FORBIDDEN to look ahead to future steps or assume knowledge from them
    45→- 💬 Approach: Systematic setup with clear reporting to user
    46→- 📋 Detect existing workflow state and handle continuation properly
    47→
    48→## EXECUTION PROTOCOLS:
    49→
    50→- 🎯 Show your analysis of current state before taking any action
    51→- 💾 Initialize document structure and update frontmatter appropriately
    52→- 📖 Set up frontmatter `stepsCompleted: [1]` before loading next step
    53→- 🚫 FORBIDDEN to load next step until user selects 'C' (Continue)
    54→
    55→## CONTEXT BOUNDARIES:
    56→
    57→- Available context: Variables from workflow.md are available in memory
    58→- Focus: Workflow initialization and document setup only
    59→- Limits: Don't assume knowledge from other steps or create content yet
    60→- Dependencies: Configuration loaded from workflow.md initialization
    61→
    62→## Sequence of Instructions (Do not deviate, skip, or optimize)
    63→
    64→### 1. Check for Existing Workflow State
    65→
    66→First, check if the output document already exists:
    67→
    68→**Workflow State Detection:**
    69→
    70→- Look for file at `{output_folder}/analysis/*product-brief*.md`
    71→- If exists, read the complete file including frontmatter
    72→- If not exists, this is a fresh workflow
    73→
    74→### 2. Handle Continuation (If Document Exists)
    75→
    76→If the document exists and has frontmatter with `stepsCompleted`:
    77→
    78→**Continuation Protocol:**
    79→
    80→- **STOP immediately** and load `{workflow_path}/steps/step-01b-continue.md`
    81→- Do not proceed with any initialization tasks
    82→- Let step-01b handle all continuation logic
    83→- This is an auto-proceed situation - no user choice needed
    84→
    85→### 3. Fresh Workflow Setup (If No Document)
    86→
    87→If no document exists or no `stepsCompleted` in frontmatter:
    88→
    89→#### A. Input Document Discovery
    90→
    91→Discover and load context documents using smart discovery:
    92→
    93→**Research Documents (Priority: Sharded → Whole):**
    94→
    95→1. Check for sharded research folder: `{output_folder}/analysis/research/**/*.md`
    96→2. If folder exists: Load EVERY file in that folder completely
    97→3. If no folder exists: Try whole file: `{output_folder}/analysis/research/*research*.md`
    98→4. Add discovered files to `inputDocuments` frontmatter
    99→
   100→**Brainstorming Documents (Priority: Sharded → Whole):**
   101→
   102→1. Check for sharded brainstorming folder: `{output_folder}/analysis/*brainstorm*/**/*.md`
   103→2. If folder exists: Load useful brainstorming files completely
   104→3. If no folder exists: Try whole file: `{output_folder}/analysis/*brainstorm*.md`
   105→4. Add discovered files to `inputDocuments` frontmatter
   106→
   107→**Project Documentation (Existing Projects):**
   108→
   109→1. Look for index file: `{output_folder}/**/index.md`
   110→2. Load index.md to understand what project files are available
   111→3. Read available files from index to understand existing project context
   112→4. Add discovered files to `inputDocuments` frontmatter
   113→
   114→#### B. Create Initial Document
   115→
   116→**Document Setup:**
   117→
   118→- Copy the template from `{productBriefTemplate}` to `{outputFile}`
   119→- Initialize frontmatter with proper structure:
   120→
   121→```yaml
   122→---
   123→stepsCompleted: []
   124→inputDocuments: []
   125→workflowType: 'product-brief'
   126→lastStep: 0
   127→project_name: '{{project_name}}'
   128→user_name: '{{user_name}}'
   129→date: '{{date}}'
   130→---
   131→```
   132→
   133→#### C. Present Initialization Results
   134→
   135→**Setup Report to User:**
   136→"Welcome {{user_name}}! I've set up your product brief workspace for {{project_name}}.
   137→
   138→**Document Setup:**
   139→
   140→- Created: `{outputFile}` from template
   141→- Initialized frontmatter with workflow state
   142→
   143→**Input Documents Discovered:**
   144→
   145→- Research: {number of research files loaded or "None found"}
   146→- Brainstorming: {number of brainstorming files loaded or "None found"}
   147→- Project docs: {number of project files loaded or "None found"}
   148→
   149→**Files loaded:** {list of specific file names or "No additional documents found"}
   150→
   151→Do you have any other documents you'd like me to include, or shall we continue to the next step?"
   152→
   153→### 4. Present MENU OPTIONS
   154→
   155→Display: "**Proceeding to product vision discovery...**"
   156→
   157→#### Menu Handling Logic:
   158→
   159→- After setup report is presented, immediately load, read entire file, then execute {nextStepFile}
   160→
   161→#### EXECUTION RULES:
   162→
   163→- This is an initialization step with auto-proceed after setup completion
   164→- Proceed directly to next step after document setup and reporting
   165→
   166→## CRITICAL STEP COMPLETION NOTE
   167→
   168→ONLY WHEN [setup completion is achieved and frontmatter properly updated], will you then load and read fully `{nextStepFile}` to execute and begin product vision discovery.
   169→
   170→---
   171→
   172→## 🚨 SYSTEM SUCCESS/FAILURE METRICS
   173→
   174→### ✅ SUCCESS:
   175→
   176→- Existing workflow detected and properly handed off to step-01b
   177→- Fresh workflow initialized with template and proper frontmatter
   178→- Input documents discovered and loaded using sharded-first logic
   179→- All discovered files tracked in frontmatter `inputDocuments`
   180→- Menu presented and user input handled correctly
   181→- Frontmatter updated with `stepsCompleted: [1]` before proceeding
   182→
   183→### ❌ SYSTEM FAILURE:
   184→
   185→- Proceeding with fresh initialization when existing workflow exists
   186→- Not updating frontmatter with discovered input documents
   187→- Creating document without proper template structure
   188→- Not checking sharded folders first before whole files
   189→- Not reporting discovered documents to user clearly
   190→- Proceeding without user selecting 'C' (Continue)
   191→
   192→**Master Rule:** Skipping steps, optimizing sequences, or not following exact instructions is FORBIDDEN and constitutes SYSTEM FAILURE.
   193→