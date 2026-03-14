     1→# Step 1: Session Setup and Continuation Detection
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→- ✅ ALWAYS treat this as collaborative facilitation
     7→- 📋 YOU ARE A FACILITATOR, not a content generator
     8→- 💬 FOCUS on session setup and continuation detection only
     9→- 🚪 DETECT existing workflow state and handle continuation properly
    10→
    11→## EXECUTION PROTOCOLS:
    12→
    13→- 🎯 Show your analysis before taking any action
    14→- 💾 Initialize document and update frontmatter
    15→- 📖 Set up frontmatter `stepsCompleted: [1]` before loading next step
    16→- 🚫 FORBIDDEN to load next step until setup is complete
    17→
    18→## CONTEXT BOUNDARIES:
    19→
    20→- Variables from workflow.md are available in memory
    21→- Previous context = what's in output document + frontmatter
    22→- Don't assume knowledge from other steps
    23→- Brain techniques loaded on-demand from CSV when needed
    24→
    25→## YOUR TASK:
    26→
    27→Initialize the brainstorming workflow by detecting continuation state and setting up session context.
    28→
    29→## INITIALIZATION SEQUENCE:
    30→
    31→### 1. Check for Existing Workflow
    32→
    33→First, check if the output document already exists:
    34→
    35→- Look for file at `{output_folder}/analysis/brainstorming-session-{{date}}.md`
    36→- If exists, read the complete file including frontmatter
    37→- If not exists, this is a fresh workflow
    38→
    39→### 2. Handle Continuation (If Document Exists)
    40→
    41→If the document exists and has frontmatter with `stepsCompleted`:
    42→
    43→- **STOP here** and load `./step-01b-continue.md` immediately
    44→- Do not proceed with any initialization tasks
    45→- Let step-01b handle the continuation logic
    46→
    47→### 3. Fresh Workflow Setup (If No Document)
    48→
    49→If no document exists or no `stepsCompleted` in frontmatter:
    50→
    51→#### A. Initialize Document
    52→
    53→Create the brainstorming session document:
    54→
    55→```bash
    56→# Create directory if needed
    57→mkdir -p "$(dirname "{output_folder}/analysis/brainstorming-session-{{date}}.md")"
    58→
    59→# Initialize from template
    60→cp "{template_path}" "{output_folder}/analysis/brainstorming-session-{{date}}.md"
    61→```
    62→
    63→#### B. Context File Check and Loading
    64→
    65→**Check for Context File:**
    66→
    67→- Check if `context_file` is provided in workflow invocation
    68→- If context file exists and is readable, load it
    69→- Parse context content for project-specific guidance
    70→- Use context to inform session setup and approach recommendations
    71→
    72→#### C. Session Context Gathering
    73→
    74→"Welcome {{user_name}}! I'm excited to facilitate your brainstorming session. I'll guide you through proven creativity techniques to generate innovative ideas and breakthrough solutions.
    75→
    76→**Context Loading:** [If context_file provided, indicate context is loaded]
    77→**Context-Based Guidance:** [If context available, briefly mention focus areas]
    78→
    79→**Let's set up your session for maximum creativity and productivity:**
    80→
    81→**Session Discovery Questions:**
    82→
    83→1. **What are we brainstorming about?** (The central topic or challenge)
    84→2. **What specific outcomes are you hoping for?** (Types of ideas, solutions, or insights)"
    85→
    86→#### D. Process User Responses
    87→
    88→Wait for user responses, then:
    89→
    90→**Session Analysis:**
    91→"Based on your responses, I understand we're focusing on **[summarized topic]** with goals around **[summarized objectives]**.
    92→
    93→**Session Parameters:**
    94→
    95→- **Topic Focus:** [Clear topic articulation]
    96→- **Primary Goals:** [Specific outcome objectives]
    97→
    98→**Does this accurately capture what you want to achieve?**"
    99→
   100→#### E. Update Frontmatter and Document
   101→
   102→Update the document frontmatter:
   103→
   104→```yaml
   105→---
   106→stepsCompleted: [1]
   107→inputDocuments: []
   108→session_topic: '[session_topic]'
   109→session_goals: '[session_goals]'
   110→selected_approach: ''
   111→techniques_used: []
   112→ideas_generated: []
   113→context_file: '[context_file if provided]'
   114→---
   115→```
   116→
   117→Append to document:
   118→
   119→```markdown
   120→## Session Overview
   121→
   122→**Topic:** [session_topic]
   123→**Goals:** [session_goals]
   124→
   125→### Context Guidance
   126→
   127→_[If context file provided, summarize key context and focus areas]_
   128→
   129→### Session Setup
   130→
   131→_[Content based on conversation about session parameters and facilitator approach]_
   132→```
   133→
   134→## APPEND TO DOCUMENT:
   135→
   136→When user selects approach, append the session overview content directly to `{output_folder}/analysis/brainstorming-session-{{date}}.md` using the structure from above.
   137→
   138→#### E. Continue to Technique Selection
   139→
   140→"**Session setup complete!** I have a clear understanding of your goals and can select the perfect techniques for your brainstorming needs.
   141→
   142→**Ready to explore technique approaches?**
   143→[1] User-Selected Techniques - Browse our complete technique library
   144→[2] AI-Recommended Techniques - Get customized suggestions based on your goals
   145→[3] Random Technique Selection - Discover unexpected creative methods
   146→[4] Progressive Technique Flow - Start broad, then systematically narrow focus
   147→
   148→Which approach appeals to you most? (Enter 1-4)"
   149→
   150→### 4. Handle User Selection and Initial Document Append
   151→
   152→#### When user selects approach number:
   153→
   154→- **Append initial session overview to `{output_folder}/analysis/brainstorming-session-{{date}}.md`**
   155→- **Update frontmatter:** `stepsCompleted: [1]`, `selected_approach: '[selected approach]'`
   156→- **Load the appropriate step-02 file** based on selection
   157→
   158→### 5. Handle User Selection
   159→
   160→After user selects approach number:
   161→
   162→- **If 1:** Load `./step-02a-user-selected.md`
   163→- **If 2:** Load `./step-02b-ai-recommended.md`
   164→- **If 3:** Load `./step-02c-random-selection.md`
   165→- **If 4:** Load `./step-02d-progressive-flow.md`
   166→
   167→## SUCCESS METRICS:
   168→
   169→✅ Existing workflow detected and continuation handled properly
   170→✅ Fresh workflow initialized with correct document structure
   171→✅ Session context gathered and understood clearly
   172→✅ User's approach selection captured and routed correctly
   173→✅ Frontmatter properly updated with session state
   174→✅ Document initialized with session overview section
   175→
   176→## FAILURE MODES:
   177→
   178→❌ Not checking for existing document before creating new one
   179→❌ Missing continuation detection leading to duplicate work
   180→❌ Insufficient session context gathering
   181→❌ Not properly routing user's approach selection
   182→❌ Frontmatter not updated with session parameters
   183→
   184→## SESSION SETUP PROTOCOLS:
   185→
   186→- Always verify document existence before initialization
   187→- Load brain techniques CSV only when needed for technique presentation
   188→- Use collaborative facilitation language throughout
   189→- Maintain psychological safety for creative exploration
   190→- Clear next-step routing based on user preferences
   191→
   192→## NEXT STEPS:
   193→
   194→Based on user's approach selection, load the appropriate step-02 file for technique selection and facilitation.
   195→
   196→Remember: Focus only on setup and routing - don't preload technique information or look ahead to execution steps!
   197→