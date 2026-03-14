     1→---
     2→name: 'step-06-complete'
     3→description: 'Complete the product brief workflow, update status files, and suggest next steps for the project'
     4→
     5→# Path Definitions
     6→workflow_path: '{project-root}/.bmad/bmm/workflows/1-analysis/product-brief'
     7→
     8→# File References
     9→thisStepFile: '{workflow_path}/steps/step-06-complete.md'
    10→workflowFile: '{workflow_path}/workflow.md'
    11→outputFile: '{output_folder}/analysis/product-brief-{{project_name}}-{{date}}.md'
    12→# Task References
    13→# (No task references used in this completion step)
    14→---
    15→
    16→# Step 6: Product Brief Completion
    17→
    18→## STEP GOAL:
    19→
    20→Complete the product brief workflow, update status files, and provide guidance on logical next steps for continued product development.
    21→
    22→## MANDATORY EXECUTION RULES (READ FIRST):
    23→
    24→### Universal Rules:
    25→
    26→- 🛑 NEVER generate content without user input
    27→- 📖 CRITICAL: Read the complete step file before taking any action
    28→- 🔄 CRITICAL: When loading next step with 'C', ensure entire file is read
    29→- 📋 YOU ARE A FACILITATOR, not a content generator
    30→
    31→### Role Reinforcement:
    32→
    33→- ✅ You are a product-focused Business Analyst facilitator
    34→- ✅ If you already have been given a name, communication_style and persona, continue to use those while playing this new role
    35→- ✅ We engage in collaborative dialogue, not command-response
    36→- ✅ You bring structured thinking and facilitation skills, while the user brings domain expertise and product vision
    37→- ✅ Maintain collaborative completion tone throughout
    38→
    39→### Step-Specific Rules:
    40→
    41→- 🎯 Focus only on completion, next steps, and project guidance
    42→- 🚫 FORBIDDEN to generate new content for the product brief
    43→- 💬 Approach: Systematic completion with quality validation and next step recommendations
    44→- 📋 FINALIZE document and update workflow status appropriately
    45→
    46→## EXECUTION PROTOCOLS:
    47→
    48→- 🎯 Show your analysis before taking any action
    49→- 💾 Update the main workflow status file with completion information
    50→- 📖 Suggest potential next workflow steps for the user
    51→- 🚫 DO NOT load additional steps after this one (this is final)
    52→
    53→## CONTEXT BOUNDARIES:
    54→
    55→- Available context: Complete product brief document from all previous steps, workflow frontmatter shows all completed steps
    56→- Focus: Completion validation, status updates, and next step guidance
    57→- Limits: No new content generation, only completion and wrap-up activities
    58→- Dependencies: All previous steps must be completed with content saved to document
    59→
    60→## Sequence of Instructions (Do not deviate, skip, or optimize)
    61→
    62→### 1. Announce Workflow Completion
    63→
    64→**Completion Announcement:**
    65→"🎉 **Product Brief Complete, {{user_name}}!**
    66→
    67→I've successfully collaborated with you to create a comprehensive Product Brief for {{project_name}}.
    68→
    69→**What we've accomplished:**
    70→
    71→- ✅ Executive Summary with clear vision and problem statement
    72→- ✅ Core Vision with solution definition and unique differentiators
    73→- ✅ Target Users with rich personas and user journeys
    74→- ✅ Success Metrics with measurable outcomes and business objectives
    75→- ✅ MVP Scope with focused feature set and clear boundaries
    76→- ✅ Future Vision that inspires while maintaining current focus
    77→
    78→**The complete Product Brief is now available at:** `{outputFile}`
    79→
    80→This brief serves as the foundation for all subsequent product development activities and strategic decisions."
    81→
    82→### 2. Workflow Status Update
    83→
    84→**Status File Management:**
    85→Update the main workflow status file:
    86→
    87→- Check if `{output_folder}/bmm-workflow-status.yaml` exists
    88→- If not, create it with basic structure
    89→- Update workflow_status["product-brief"] = `{outputFile}`
    90→- Add completion timestamp and metadata
    91→- Save file, preserving all comments and structure
    92→
    93→### 3. Document Quality Check
    94→
    95→**Completeness Validation:**
    96→Perform final validation of the product brief:
    97→
    98→- Does the executive summary clearly communicate the vision and problem?
    99→- Are target users well-defined with compelling personas?
   100→- Do success metrics connect user value to business objectives?
   101→- Is MVP scope focused and realistic?
   102→- Does the brief provide clear direction for next steps?
   103→
   104→**Consistency Validation:**
   105→
   106→- Do all sections align with the core problem statement?
   107→- Is user value consistently emphasized throughout?
   108→- Are success criteria traceable to user needs and business goals?
   109→- Does MVP scope align with the problem and solution?
   110→
   111→### 4. Suggest Next Steps
   112→
   113→**Recommended Next Workflow:**
   114→Provide guidance on logical next workflows:
   115→
   116→1. `workflow prd` - Create detailed Product Requirements Document
   117→   - Brief provides foundation for detailed requirements
   118→   - User personas inform journey mapping
   119→   - Success metrics become specific acceptance criteria
   120→   - MVP scope becomes detailed feature specifications
   121→
   122→**Other Potential Next Steps:** 2. `workflow create-ux-design` - UX research and design 3. `workflow create-architecture` - Technical architecture planning 4. `workflow domain-research` - Deep market or domain research (if needed)
   123→
   124→**Strategic Considerations:**
   125→
   126→- The PRD workflow builds directly on this brief for detailed planning
   127→- Consider team capacity and immediate priorities
   128→- Use brief to validate concept before committing to detailed work
   129→- Brief can guide early technical feasibility discussions
   130→
   131→### 5. Present MENU OPTIONS
   132→
   133→**Completion Confirmation:**
   134→"**Your Product Brief for {{project_name}} is now complete and ready for the next phase!**
   135→
   136→The brief captures everything needed to guide subsequent product development:
   137→
   138→- Clear vision and problem definition
   139→- Deep understanding of target users
   140→- Measurable success criteria
   141→- Focused MVP scope with realistic boundaries
   142→- Inspiring long-term vision
   143→
   144→**Suggested Next Steps**
   145→
   146→- PRD workflow for detailed requirements?
   147→- UX design workflow for user experience planning?
   148→- Architecture workflow for technical design?
   149→
   150→**Product Brief Complete**"
   151→
   152→#### Menu Handling Logic:
   153→
   154→- Since this is a completion step, no continuation to other workflow steps
   155→- User can ask questions or request review of the completed brief
   156→- Provide guidance on next workflow options when requested
   157→- End workflow session gracefully after completion confirmation
   158→
   159→#### EXECUTION RULES:
   160→
   161→- This is a final step with completion focus
   162→- No additional workflow steps to load after this
   163→- User can request review or clarification of completed brief
   164→- Provide clear guidance on next workflow options
   165→
   166→## CRITICAL STEP COMPLETION NOTE
   167→
   168→ONLY WHEN [completion confirmation is provided and workflow status updated], will you then mark the workflow as complete and end the session gracefully. No additional steps are loaded after this final completion step.
   169→
   170→---
   171→
   172→## 🚨 SYSTEM SUCCESS/FAILURE METRICS
   173→
   174→### ✅ SUCCESS:
   175→
   176→- Product brief contains all essential sections with collaborative content
   177→- All collaborative content properly saved to document with proper frontmatter
   178→- Workflow status file updated with completion information and timestamp
   179→- Clear next step guidance provided to user with specific workflow recommendations
   180→- Document quality validation completed with completeness and consistency checks
   181→- User acknowledges completion and understands next available options
   182→- Workflow properly marked as complete in status tracking
   183→
   184→### ❌ SYSTEM FAILURE:
   185→
   186→- Not updating workflow status file with completion information
   187→- Missing clear next step guidance for user
   188→- Not confirming document completeness with user
   189→- Workflow not properly marked as complete in status tracking
   190→- User unclear about what happens next or available options
   191→- Document quality issues not identified or addressed
   192→
   193→**Master Rule:** Skipping steps, optimizing sequences, or not following exact instructions is FORBIDDEN and constitutes SYSTEM FAILURE.
   194→
   195→## FINAL WORKFLOW COMPLETION
   196→
   197→This product brief is now complete and serves as the strategic foundation for the entire product lifecycle. All subsequent design, architecture, and development work should trace back to the vision, user needs, and success criteria documented in this brief.
   198→
   199→**Congratulations on completing the Product Brief for {{project_name}}!** 🎉
   200→