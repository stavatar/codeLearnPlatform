     1→# Step 1: Workflow Initialization
     2→
     3→**Progress: Step 1 of 10** - Next: Project Discovery
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on initialization and setup only - don't look ahead to future steps
    14→- 🚪 DETECT existing workflow state and handle continuation properly
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- 💾 Initialize document and update frontmatter
    20→- 📖 Set up frontmatter `stepsCompleted: [1]` before loading next step
    21→- 🚫 FORBIDDEN to load next step until setup is complete
    22→
    23→## CONTEXT BOUNDARIES:
    24→
    25→- Variables from workflow.md are available in memory
    26→- Previous context = what's in output document + frontmatter
    27→- Don't assume knowledge from other steps
    28→- Input document discovery happens in this step
    29→
    30→## YOUR TASK:
    31→
    32→Initialize the PRD workflow by detecting continuation state and setting up the document.
    33→
    34→## INITIALIZATION SEQUENCE:
    35→
    36→### 1. Check for Existing Workflow
    37→
    38→First, check if the output document already exists:
    39→
    40→- Look for file at `{output_folder}/prd.md`
    41→- If exists, read the complete file including frontmatter
    42→- If not exists, this is a fresh workflow
    43→
    44→### 2. Handle Continuation (If Document Exists)
    45→
    46→If the document exists and has frontmatter with `stepsCompleted`:
    47→
    48→- **STOP here** and load `./step-01b-continue.md` immediately
    49→- Do not proceed with any initialization tasks
    50→- Let step-01b handle the continuation logic
    51→
    52→### 3. Fresh Workflow Setup (If No Document)
    53→
    54→If no document exists or no `stepsCompleted` in frontmatter:
    55→
    56→#### A. Input Document Discovery
    57→
    58→Discover and load context documents using smart discovery:
    59→
    60→**Product Brief (Priority: Analysis → Main → Sharded → Whole):**
    61→
    62→1. Check analysis folder: `{output_folder}/analysis/*brief*.md`
    63→2. If no analysis files: Try main folder: `{output_folder}/*brief*.md`
    64→3. If no main files: Check for sharded brief folder: `{output_folder}/*brief*/**/*.md`
    65→4. If sharded folder exists: Load EVERY file in that folder completely
    66→5. Add discovered files to `inputDocuments` frontmatter
    67→
    68→**Research Documents (Priority: Analysis → Main → Sharded → Whole):**
    69→
    70→1. Check analysis folder: `{output_folder}/analysis/research/*research*.md`
    71→2. If no analysis files: Try main folder: `{output_folder}/*research*.md`
    72→3. If no main files: Check for sharded research folder: `{output_folder}/*research*/**/*.md`
    73→4. Load useful research files completely
    74→5. Add discovered files to `inputDocuments` frontmatter
    75→
    76→**Brainstorming Documents (Priority: Analysis → Main):**
    77→
    78→1. Check analysis folder: `{output_folder}/analysis/brainstorming/*brainstorming*.md`
    79→2. If no analysis files: Try main folder: `{output_folder}/*brainstorming*.md`
    80→3. Add discovered files to `inputDocuments` frontmatter
    81→
    82→**Project Documentation (Existing Projects):**
    83→
    84→1. Look for index file: `{output_folder}/index.md`
    85→2. CRITICAL: Load index.md to understand what project files are available
    86→3. Read available files from index to understand existing project context
    87→4. This provides essential context for extending existing project with new PRD
    88→5. Add discovered files to `inputDocuments` frontmatter
    89→
    90→**Loading Rules:**
    91→
    92→- Load ALL discovered files completely (no offset/limit)
    93→- For sharded folders, load ALL files to get complete picture
    94→- For existing projects, use index.md as guide to what's relevant
    95→- Track all successfully loaded files in frontmatter `inputDocuments` array
    96→
    97→#### B. Create Initial Document
    98→
    99→Copy the template from `{installed_path}/prd-template.md` to `{output_folder}/prd.md`
   100→Initialize frontmatter with:
   101→
   102→```yaml
   103→---
   104→stepsCompleted: []
   105→inputDocuments: []
   106→workflowType: 'prd'
   107→lastStep: 0
   108→project_name: '{{project_name}}'
   109→user_name: '{{user_name}}'
   110→date: '{{date}}'
   111→---
   112→```
   113→
   114→#### C. Complete Initialization and Report
   115→
   116→Complete setup and report to user:
   117→
   118→**Document Setup:**
   119→
   120→- Created: `{output_folder}/prd.md` from template
   121→- Initialized frontmatter with workflow state
   122→
   123→**Input Documents Discovered:**
   124→Report what was found:
   125→"Welcome {{user_name}}! I've set up your PRD workspace for {{project_name}}.
   126→
   127→**Documents Found:**
   128→
   129→- Product brief: {number of brief files loaded or "None found"}
   130→- Research: {number of research files loaded or "None found"}
   131→- Project docs: {number of project files loaded or "None found"}
   132→
   133→**Files loaded:** {list of specific file names or "No additional documents found"}
   134→
   135→Do you have any other documents you'd like me to include, or shall we continue to the next step?
   136→
   137→[C] Continue - Save this and move to Project Discovery (Step 2 of 10)
   138→
   139→## SUCCESS METRICS:
   140→
   141→✅ Existing workflow detected and handed off to step-01b correctly
   142→✅ Fresh workflow initialized with template and frontmatter
   143→✅ Input documents discovered and loaded using sharded-first logic
   144→✅ All discovered files tracked in frontmatter `inputDocuments`
   145→✅ User confirmed document setup and can proceed
   146→
   147→## FAILURE MODES:
   148→
   149→❌ Proceeding with fresh initialization when existing workflow exists
   150→❌ Not updating frontmatter with discovered input documents
   151→❌ Creating document without proper template
   152→❌ Not checking sharded folders first before whole files
   153→❌ Not reporting what documents were found to user
   154→
   155→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   156→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   157→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   158→
   159→## NEXT STEP:
   160→
   161→After user selects [C] to continue, load `{installed_path}/step/step-02-discovery.md` to begin the project discovery phase.
   162→