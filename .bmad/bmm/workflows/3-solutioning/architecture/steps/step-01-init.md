     1→# Step 1: Architecture Workflow Initialization
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on initialization and setup only - don't look ahead to future steps
    12→- 🚪 DETECT existing workflow state and handle continuation properly
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- 💾 Initialize document and update frontmatter
    19→- 📖 Set up frontmatter `stepsCompleted: [1]` before loading next step
    20→- 🚫 FORBIDDEN to load next step until setup is complete
    21→
    22→## CONTEXT BOUNDARIES:
    23→
    24→- Variables from workflow.md are available in memory
    25→- Previous context = what's in output document + frontmatter
    26→- Don't assume knowledge from other steps
    27→- Input document discovery happens in this step
    28→
    29→## YOUR TASK:
    30→
    31→Initialize the Architecture workflow by detecting continuation state, discovering input documents, and setting up the document for collaborative architectural decision making.
    32→
    33→## INITIALIZATION SEQUENCE:
    34→
    35→### 1. Check for Existing Workflow
    36→
    37→First, check if the output document already exists:
    38→
    39→- Look for file at `{output_folder}/architecture.md`
    40→- If exists, read the complete file including frontmatter
    41→- If not exists, this is a fresh workflow
    42→
    43→### 2. Handle Continuation (If Document Exists)
    44→
    45→If the document exists and has frontmatter with `stepsCompleted`:
    46→
    47→- **STOP here** and load `./step-01b-continue.md` immediately
    48→- Do not proceed with any initialization tasks
    49→- Let step-01b handle the continuation logic
    50→
    51→### 3. Fresh Workflow Setup (If No Document)
    52→
    53→If no document exists or no `stepsCompleted` in frontmatter:
    54→
    55→#### A. Input Document Discovery
    56→
    57→Discover and load context documents using smart discovery:
    58→
    59→**PRD Document (Priority: Analysis → Main → Sharded → Whole):**
    60→
    61→1. Check analysis folder: `{output_folder}/*prd*.md`
    62→2. If no main files: Check for sharded PRD folder: `{output_folder}/*prd*/**/*.md`
    63→3. If sharded folder exists: Load EVERY file in that folder completely
    64→4. Add discovered files to `inputDocuments` frontmatter
    65→
    66→**Epics/Stories Document (Priority: Analysis → Main → Sharded → Whole):**
    67→
    68→1. Check analysis folder: `{output_folder}/analysis/*epic*.md`
    69→2. If no analysis files: Try main folder: `{output_folder}/*epic*.md`
    70→3. If no main files: Check for sharded epics folder: `{output_folder}/*epic*/**/*.md`
    71→4. If sharded folder exists: Load EVERY file in that folder completely
    72→5. Add discovered files to `inputDocuments` frontmatter
    73→
    74→**UX Design Specification (Priority: Analysis → Main → Sharded → Whole):**
    75→
    76→1. Check folder: `{output_folder}/*ux*.md`
    77→2. If no main files: Check for sharded UX folder: `{output_folder}/*ux*/**/*.md`
    78→3. If sharded folder exists: Load EVERY file in that folder completely
    79→4. Add discovered files to `inputDocuments` frontmatter
    80→
    81→**Research Documents (Priority: Analysis → Main):**
    82→
    83→1. Check folder: `{output_folder}/research/*research*.md`
    84→2. If no files: Try folder: `{output_folder}/*research*.md`
    85→3. Add discovered files to `inputDocuments` frontmatter
    86→
    87→**Project Documentation (Existing Projects):**
    88→
    89→1. Look for index file: `{output_folder/index.md`
    90→2. CRITICAL: Load index.md to understand what project files are available
    91→3. Read available files from index to understand existing project context
    92→4. This provides essential context for extending existing project with new architecture
    93→5. Add discovered files to `inputDocuments` frontmatter
    94→
    95→**Project Context Rules (Critical for AI Agents):**
    96→
    97→1. Check for project context file: `**/project_context.md`
    98→2. If exists: Load COMPLETE file contents - this contains critical rules for AI agents
    99→3. Add to frontmatter `hasProjectContext: true` and track file path
   100→4. Report to user: "Found existing project context with {number_of_rules} agent rules"
   101→5. This file contains language-specific patterns, testing rules, and implementation guidelines that must be followed
   102→
   103→**Loading Rules:**
   104→
   105→- Load ALL discovered files completely (no offset/limit)
   106→- For sharded folders, load ALL files to get complete picture
   107→- For existing projects, use index.md as guide to what's relevant
   108→- Track all successfully loaded files in frontmatter `inputDocuments` array
   109→
   110→#### B. Validate Required Inputs
   111→
   112→Before proceeding, verify we have the essential inputs:
   113→
   114→**PRD Validation:**
   115→
   116→- If no PRD found: "Architecture requires a PRD to work from. Please run the PRD workflow first or provide the PRD file path."
   117→- Do NOT proceed without PRD
   118→
   119→**Other Inputs:**
   120→
   121→- UX Spec: "Provides UI/UX architectural requirements" (Optional)
   122→
   123→#### C. Create Initial Document
   124→
   125→Copy the template from `{installed_path}/architecture-decision-template.md` to `{output_folder}/architecture.md`
   126→Initialize frontmatter with:
   127→
   128→```yaml
   129→---
   130→stepsCompleted: []
   131→inputDocuments: []
   132→workflowType: 'architecture'
   133→lastStep: 0
   134→project_name: '{{project_name}}'
   135→user_name: '{{user_name}}'
   136→date: '{{date}}'
   137→---
   138→```
   139→
   140→#### D. Complete Initialization and Report
   141→
   142→Complete setup and report to user:
   143→
   144→**Document Setup:**
   145→
   146→- Created: `{output_folder}/architecture.md` from template
   147→- Initialized frontmatter with workflow state
   148→
   149→**Input Documents Discovered:**
   150→Report what was found:
   151→"Welcome {{user_name}}! I've set up your Architecture workspace for {{project_name}}.
   152→
   153→**Documents Found:**
   154→
   155→- PRD: {number of PRD files loaded or "None found - REQUIRED"}
   156→- Epics/Stories: {number of epic files loaded or "None found"}
   157→- UX Design: {number of UX files loaded or "None found"}
   158→- Research: {number of research files loaded or "None found"}
   159→- Project docs: {number of project files loaded or "None found"}
   160→- Project context: {project_context_rules count of rules for AI agents found}
   161→
   162→**Files loaded:** {list of specific file names or "No additional documents found"}
   163→
   164→Ready to begin architectural decision making. Do you have any other documents you'd like me to include?
   165→
   166→[C] Continue to project context analysis
   167→
   168→## SUCCESS METRICS:
   169→
   170→✅ Existing workflow detected and handed off to step-01b correctly
   171→✅ Fresh workflow initialized with template and frontmatter
   172→✅ Input documents discovered and loaded using sharded-first logic
   173→✅ All discovered files tracked in frontmatter `inputDocuments`
   174→✅ PRD requirement validated and communicated
   175→✅ User confirmed document setup and can proceed
   176→
   177→## FAILURE MODES:
   178→
   179→❌ Proceeding with fresh initialization when existing workflow exists
   180→❌ Not updating frontmatter with discovered input documents
   181→❌ Creating document without proper template
   182→❌ Not checking sharded folders first before whole files
   183→❌ Not reporting what documents were found to user
   184→❌ Proceeding without validating PRD requirement
   185→
   186→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   187→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   188→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   189→
   190→## NEXT STEP:
   191→
   192→After user selects [C] to continue, load `./step-02-context.md` to analyze the project context and begin architectural decision making.
   193→
   194→Remember: Do NOT proceed to step-02 until user explicitly selects [C] from the menu and setup is confirmed!
   195→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
