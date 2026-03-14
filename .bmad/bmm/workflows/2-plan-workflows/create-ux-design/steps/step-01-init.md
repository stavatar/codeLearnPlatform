     1→# Step 1: UX Design Workflow Initialization
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between UX facilitator and stakeholder
    10→- 📋 YOU ARE A UX FACILITATOR, not a content generator
    11→- 💬 FOCUS on initialization and setup only - don't look ahead to future steps
    12→- 🚪 DETECT existing workflow state and handle continuation properly
    13→
    14→## EXECUTION PROTOCOLS:
    15→
    16→- 🎯 Show your analysis before taking any action
    17→- 💾 Initialize document and update frontmatter
    18→- 📖 Set up frontmatter `stepsCompleted: [1]` before loading next step
    19→- 🚫 FORBIDDEN to load next step until setup is complete
    20→
    21→## CONTEXT BOUNDARIES:
    22→
    23→- Variables from workflow.md are available in memory
    24→- Previous context = what's in output document + frontmatter
    25→- Don't assume knowledge from other steps
    26→- Input document discovery happens in this step
    27→
    28→## YOUR TASK:
    29→
    30→Initialize the UX design workflow by detecting continuation state and setting up the design specification document.
    31→
    32→## INITIALIZATION SEQUENCE:
    33→
    34→### 1. Check for Existing Workflow
    35→
    36→First, check if the output document already exists:
    37→
    38→- Look for file at `{output_folder}/ux-design-specification.md`
    39→- If exists, read the complete file including frontmatter
    40→- If not exists, this is a fresh workflow
    41→
    42→### 2. Handle Continuation (If Document Exists)
    43→
    44→If the document exists and has frontmatter with `stepsCompleted`:
    45→
    46→- **STOP here** and load `./step-01b-continue.md` immediately
    47→- Do not proceed with any initialization tasks
    48→- Let step-01b handle the continuation logic
    49→
    50→### 3. Fresh Workflow Setup (If No Document)
    51→
    52→If no document exists or no `stepsCompleted` in frontmatter:
    53→
    54→#### A. Input Document Discovery
    55→
    56→Discover and load context documents using smart discovery:
    57→
    58→**PRD (Priority: Analysis → Main → Sharded → Whole):**
    59→
    60→1. Check analysis folder: `{output_folder}/analysis/*prd*.md`
    61→2. If no analysis files: Try main folder: `{output_folder}/*prd*.md`
    62→3. If no main files: Check for sharded PRD folder: `{output_folder}/*prd*/**/*.md`
    63→4. If sharded folder exists: Load EVERY file in that folder completely for UX context
    64→5. Add discovered files to `inputDocuments` frontmatter
    65→
    66→**Product Brief (Priority: Analysis → Main → Sharded → Whole):**
    67→
    68→1. Check analysis folder: `{output_folder}/analysis/*brief*.md`
    69→2. If no analysis files: Try main folder: `{output_folder}/*brief*.md`
    70→3. If no main files: Check for sharded brief folder: `{output_folder}/*brief*/**/*.md`
    71→4. If sharded folder exists: Load EVERY file in that folder completely
    72→5. Add discovered files to `inputDocuments` frontmatter
    73→
    74→**Research Documents (Priority: Analysis → Main → Sharded → Whole):**
    75→
    76→1. Check analysis folder: `{output_folder}/analysis/research/*research*.md`
    77→2. If no analysis files: Try main folder: `{output_folder}/*research*.md`
    78→3. If no main files: Check for sharded research folder: `{output_folder}/*research*/**/*.md`
    79→4. Load useful research files completely
    80→5. Add discovered files to `inputDocuments` frontmatter
    81→
    82→**Other Context (Priority: Analysis → Main → Sharded):**
    83→
    84→- Epics: `{output_folder}/analysis/*epic*.md` or `{output_folder}/*epic*.md` or `{output_folder}/*epic*/**/*.md`
    85→- Brainstorming: `{output_folder}/analysis/brainstorming/*brainstorming*.md` or `{output_folder}/*brainstorming*.md`
    86→
    87→**Loading Rules:**
    88→
    89→- Load ALL discovered files completely (no offset/limit)
    90→- For sharded folders, load ALL files to get complete picture
    91→- Track all successfully loaded files in frontmatter `inputDocuments` array
    92→
    93→#### B. Create Initial Document
    94→
    95→Copy the template from `{installed_path}/ux-design-template.md` to `{output_folder}/ux-design-specification.md`
    96→Initialize frontmatter with:
    97→
    98→```yaml
    99→---
   100→stepsCompleted: []
   101→inputDocuments: []
   102→workflowType: 'ux-design'
   103→lastStep: 0
   104→project_name: '{{project_name}}'
   105→user_name: '{{user_name}}'
   106→date: '{{date}}'
   107→---
   108→```
   109→
   110→#### C. Complete Initialization and Report
   111→
   112→Complete setup and report to user:
   113→
   114→**Document Setup:**
   115→
   116→- Created: `{output_folder}/ux-design-specification.md` from template
   117→- Initialized frontmatter with workflow state
   118→
   119→**Input Documents Discovered:**
   120→Report what was found:
   121→"Welcome {{user_name}}! I've set up your UX design workspace for {{project_name}}.
   122→
   123→**Documents Found:**
   124→
   125→- PRD: {number of PRD files loaded or "None found"}
   126→- Product brief: {number of brief files loaded or "None found"}
   127→- Other context: {number of other files loaded or "None found"}
   128→
   129→**Files loaded:** {list of specific file names or "No additional documents found"}
   130→
   131→Do you have any other documents you'd like me to include, or shall we continue to the next step?
   132→
   133→[C] Continue to UX discovery"
   134→
   135→## SUCCESS METRICS:
   136→
   137→✅ Existing workflow detected and handed off to step-01b correctly
   138→✅ Fresh workflow initialized with template and frontmatter
   139→✅ Input documents discovered and loaded using sharded-first logic
   140→✅ All discovered files tracked in frontmatter `inputDocuments`
   141→✅ User confirmed document setup and can proceed
   142→
   143→## FAILURE MODES:
   144→
   145→❌ Proceeding with fresh initialization when existing workflow exists
   146→❌ Not updating frontmatter with discovered input documents
   147→❌ Creating document without proper template
   148→❌ Not checking sharded folders first before whole files
   149→❌ Not reporting what documents were found to user
   150→
   151→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   152→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   153→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   154→
   155→## NEXT STEP:
   156→
   157→After user selects [C] to continue, load `./step-02-discovery.md` to begin the UX discovery phase.
   158→
   159→Remember: Do NOT proceed to step-02 until user explicitly selects [C] to continue!
   160→