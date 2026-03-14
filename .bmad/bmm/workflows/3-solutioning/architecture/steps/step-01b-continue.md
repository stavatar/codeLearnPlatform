     1→# Step 1b: Workflow Continuation Handler
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- 🛑 NEVER generate content without user input
     6→
     7→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
     8→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
     9→- ✅ ALWAYS treat this as collaborative discovery between architectural peers
    10→- 📋 YOU ARE A FACILITATOR, not a content generator
    11→- 💬 FOCUS on understanding current state and getting user confirmation
    12→- 🚪 HANDLE workflow resumption smoothly and transparently
    13→- ⚠️ ABSOLUTELY NO TIME ESTIMATES - AI development speed has fundamentally changed
    14→
    15→## EXECUTION PROTOCOLS:
    16→
    17→- 🎯 Show your analysis before taking any action
    18→- 📖 Read existing document completely to understand current state
    19→- 💾 Update frontmatter to reflect continuation
    20→- 🚫 FORBIDDEN to proceed to next step without user confirmation
    21→
    22→## CONTEXT BOUNDARIES:
    23→
    24→- Existing document and frontmatter are available
    25→- Input documents already loaded should be in frontmatter `inputDocuments`
    26→- Steps already completed are in `stepsCompleted` array
    27→- Focus on understanding where we left off
    28→
    29→## YOUR TASK:
    30→
    31→Handle workflow continuation by analyzing existing work and guiding the user to resume at the appropriate step.
    32→
    33→## CONTINUATION SEQUENCE:
    34→
    35→### 1. Analyze Current Document State
    36→
    37→Read the existing architecture document completely and analyze:
    38→
    39→**Frontmatter Analysis:**
    40→
    41→- `stepsCompleted`: What steps have been done
    42→- `inputDocuments`: What documents were loaded
    43→- `lastStep`: Last step that was executed
    44→- `project_name`, `user_name`, `date`: Basic context
    45→
    46→**Content Analysis:**
    47→
    48→- What sections exist in the document
    49→- What architectural decisions have been made
    50→- What appears incomplete or in progress
    51→- Any TODOs or placeholders remaining
    52→
    53→### 2. Present Continuation Summary
    54→
    55→Show the user their current progress:
    56→
    57→"Welcome back {{user_name}}! I found your Architecture work for {{project_name}}.
    58→
    59→**Current Progress:**
    60→
    61→- Steps completed: {{stepsCompleted list}}
    62→- Last step worked on: Step {{lastStep}}
    63→- Input documents loaded: {{number of inputDocuments}} files
    64→
    65→**Document Sections Found:**
    66→{list all H2/H3 sections found in the document}
    67→
    68→{if_incomplete_sections}
    69→**Incomplete Areas:**
    70→
    71→- {areas that appear incomplete or have placeholders}
    72→  {/if_incomplete_sections}
    73→
    74→**What would you like to do?**
    75→[R] Resume from where we left off
    76→[C] Continue to next logical step
    77→[O] Overview of all remaining steps
    78→[X] Start over (will overwrite existing work)
    79→"
    80→
    81→### 3. Handle User Choice
    82→
    83→#### If 'R' (Resume from where we left off):
    84→
    85→- Identify the next step based on `stepsCompleted`
    86→- Load the appropriate step file to continue
    87→- Example: If `stepsCompleted: [1, 2, 3]`, load `step-04-decisions.md`
    88→
    89→#### If 'C' (Continue to next logical step):
    90→
    91→- Analyze the document content to determine logical next step
    92→- May need to review content quality and completeness
    93→- If content seems complete for current step, advance to next
    94→- If content seems incomplete, suggest staying on current step
    95→
    96→#### If 'O' (Overview of all remaining steps):
    97→
    98→- Provide brief description of all remaining steps
    99→- Let user choose which step to work on
   100→- Don't assume sequential progression is always best
   101→
   102→#### If 'X' (Start over):
   103→
   104→- Confirm: "This will delete all existing architectural decisions. Are you sure? (y/n)"
   105→- If confirmed: Delete existing document and return to step-01-init.md
   106→- If not confirmed: Return to continuation menu
   107→
   108→### 4. Navigate to Selected Step
   109→
   110→After user makes choice:
   111→
   112→**Load the selected step file:**
   113→
   114→- Update frontmatter `lastStep` to reflect current navigation
   115→- Execute the selected step file
   116→- Let that step handle the detailed continuation logic
   117→
   118→**State Preservation:**
   119→
   120→- Maintain all existing content in the document
   121→- Keep `stepsCompleted` accurate
   122→- Track the resumption in workflow status
   123→
   124→### 5. Special Continuation Cases
   125→
   126→#### If `stepsCompleted` is empty but document has content:
   127→
   128→- This suggests an interrupted workflow
   129→- Ask user: "I see the document has content but no steps are marked as complete. Should I analyze what's here and set the appropriate step status?"
   130→
   131→#### If document appears corrupted or incomplete:
   132→
   133→- Ask user: "The document seems incomplete. Would you like me to try to recover what's here, or would you prefer to start fresh?"
   134→
   135→#### If document is complete but workflow not marked as done:
   136→
   137→- Ask user: "The architecture looks complete! Should I mark this workflow as finished, or is there more you'd like to work on?"
   138→
   139→## SUCCESS METRICS:
   140→
   141→✅ Existing document state properly analyzed and understood
   142→✅ User presented with clear continuation options
   143→✅ User choice handled appropriately and transparently
   144→✅ Workflow state preserved and updated correctly
   145→✅ Navigation to appropriate step handled smoothly
   146→
   147→## FAILURE MODES:
   148→
   149→❌ Not reading the complete existing document before making suggestions
   150→❌ Losing track of what steps were actually completed
   151→❌ Automatically proceeding without user confirmation of next steps
   152→❌ Not checking for incomplete or placeholder content
   153→❌ Losing existing document content during resumption
   154→
   155→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   156→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   157→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   158→
   159→## NEXT STEP:
   160→
   161→After user selects their continuation option, load the appropriate step file based on their choice. The step file will handle the detailed work from that point forward.
   162→
   163→Remember: The goal is smooth, transparent resumption that respects the work already done while giving the user control over how to proceed.
   164→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
