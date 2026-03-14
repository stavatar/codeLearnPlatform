     1→# Step 11: Workflow Completion
     2→
     3→**Final Step - Complete the PRD**
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- ✅ THIS IS A FINAL STEP - Workflow completion required
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- 🛑 NO content generation - this is a wrap-up step
    12→- 📋 FINALIZE document and update workflow status
    13→- 💬 FOCUS on completion, next steps, and suggestions
    14→- 🎯 UPDATE workflow status files with completion information
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- 💾 Update the main workflow status file with completion information
    20→- 📖 Suggest potential next workflow steps for the user
    21→- 🚫 DO NOT load additional steps after this one
    22→
    23→## TERMINATION STEP PROTOCOLS:
    24→
    25→- This is a FINAL step - workflow completion required
    26→- Output any remaining content if needed (none for this step)
    27→- Update the main workflow status file with finalized document
    28→- Suggest potential next steps for the user
    29→- Mark workflow as complete in status tracking
    30→
    31→## CONTEXT BOUNDARIES:
    32→
    33→- Complete PRD document is available from all previous steps
    34→- Workflow frontmatter shows all completed steps
    35→- All collaborative content has been generated and saved
    36→- Focus on completion, validation, and next steps
    37→
    38→## YOUR TASK:
    39→
    40→Complete the PRD workflow, update status files, and suggest next steps for the project.
    41→
    42→## WORKFLOW COMPLETION SEQUENCE:
    43→
    44→### 1. Announce Workflow Completion
    45→
    46→Inform user that the PRD is complete:
    47→"🎉 **PRD Complete, {{user_name}}!**
    48→
    49→I've successfully collaborated with you to create a comprehensive Product Requirements Document for {{project_name}}.
    50→
    51→**What we've accomplished:**
    52→
    53→- ✅ Executive Summary with vision and product differentiator
    54→- ✅ Success Criteria with measurable outcomes and scope definition
    55→- ✅ User Journeys covering all interaction patterns
    56→- ✅ Domain-specific requirements (if applicable)
    57→- ✅ Innovation analysis (if applicable)
    58→- ✅ Project-type specific technical requirements
    59→- ✅ Comprehensive Functional Requirements (capability contract)
    60→- ✅ Non-Functional Requirements for quality attributes
    61→
    62→**The complete PRD is now available at:** `{output_folder}/prd.md`
    63→
    64→This document is now ready to guide UX design, technical architecture, and development planning."
    65→
    66→### 2. Workflow Status Update
    67→
    68→Update the main workflow status file:
    69→
    70→- Load `{status_file}` from workflow configuration (if exists)
    71→- Update workflow_status["prd"] = "{default_output_file}"
    72→- Save file, preserving all comments and structure
    73→- Mark current timestamp as completion time
    74→
    75→### 3. Suggest Next Steps
    76→
    77→Provide guidance on logical next workflows:
    78→
    79→**Typical Next Workflows:**
    80→
    81→**Immediate Next Steps:**
    82→
    83→1. `workflow create-ux-design` - UX Design (if UI exists)
    84→   - User journey insights from step-04 will inform interaction design
    85→   - Functional requirements from step-09 define design scope
    86→
    87→2. `workflow create-architecture` - Technical architecture
    88→   - Project-type requirements from step-07 guide technical decisions
    89→   - Non-functional requirements from step-10 inform architecture choices
    90→
    91→3. `workflow create-epics-and-stories` - Epic breakdown
    92→   - Functional requirements from step-09 become epics and stories
    93→   - Scope definition from step-03 guides sprint planning
    94→
    95→**Strategic Considerations:**
    96→
    97→- UX design and architecture can happen in parallel
    98→- Epics/stories are richer when created after UX/architecture
    99→- Consider your team's capacity and priorities
   100→
   101→**What would be most valuable to tackle next?**
   102→
   103→### 4. Document Quality Check
   104→
   105→Perform final validation of the PRD:
   106→
   107→**Completeness Check:**
   108→
   109→- Does the executive summary clearly communicate the vision?
   110→- Are success criteria specific and measurable?
   111→- Do user journeys cover all major user types?
   112→- Are functional requirements comprehensive and testable?
   113→- Are non-functional requirements relevant and specific?
   114→
   115→**Consistency Check:**
   116→
   117→- Do all sections align with the product differentiator?
   118→- Is scope consistent across all sections?
   119→- Are requirements traceable to user needs and success criteria?
   120→
   121→### 5. Final Completion Confirmation
   122→
   123→Confirm completion with user:
   124→"**Your PRD for {{project_name}} is now complete and ready for the next phase!**
   125→
   126→The document contains everything needed to guide:
   127→
   128→- UX/UI design decisions
   129→- Technical architecture planning
   130→- Development prioritization and sprint planning
   131→
   132→**Ready to continue with:**
   133→
   134→- UX design workflow?
   135→- Architecture workflow?
   136→- Epic and story creation?
   137→
   138→**Or would you like to review the complete PRD first?**
   139→
   140→[Workflow Complete]"
   141→
   142→## SUCCESS METRICS:
   143→
   144→✅ PRD document contains all required sections
   145→✅ All collaborative content properly saved to document
   146→✅ Workflow status file updated with completion information
   147→✅ Clear next step guidance provided to user
   148→✅ Document quality validation completed
   149→✅ User acknowledges completion and understands next options
   150→
   151→## FAILURE MODES:
   152→
   153→❌ Not updating workflow status file with completion information
   154→❌ Missing clear next step guidance for user
   155→❌ Not confirming document completeness with user
   156→❌ Workflow not properly marked as complete in status tracking
   157→❌ User unclear about what happens next
   158→
   159→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   160→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   161→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   162→
   163→## WORKFLOW COMPLETION CHECKLIST:
   164→
   165→### Document Structure Complete:
   166→
   167→- [ ] Executive Summary with vision and differentiator
   168→- [ ] Success Criteria with measurable outcomes
   169→- [ ] Product Scope (MVP, Growth, Vision)
   170→- [ ] User Journeys (comprehensive coverage)
   171→- [ ] Domain Requirements (if applicable)
   172→- [ ] Innovation Analysis (if applicable)
   173→- [ ] Project-Type Requirements
   174→- [ ] Functional Requirements (capability contract)
   175→- [ ] Non-Functional Requirements
   176→
   177→### Process Complete:
   178→
   179→- [ ] All steps completed with user confirmation
   180→- [ ] All content saved to document
   181→- [ ] Frontmatter properly updated
   182→- [ ] Workflow status file updated
   183→- [ ] Next steps clearly communicated
   184→
   185→## NEXT STEPS GUIDANCE:
   186→
   187→**Immediate Options:**
   188→
   189→1. **UX Design** - If product has UI components
   190→2. **Technical Architecture** - System design and technology choices
   191→3. **Epic Creation** - Break down FRs into implementable stories
   192→4. **Review** - Validate PRD with stakeholders before proceeding
   193→
   194→**Recommended Sequence:**
   195→For products with UI: UX → Architecture → Epics
   196→For API/backend products: Architecture → Epics
   197→Consider team capacity and timeline constraints
   198→
   199→## WORKFLOW FINALIZATION:
   200→
   201→- Set `lastStep = 11` in document frontmatter
   202→- Update workflow status file with completion timestamp
   203→- Provide completion summary to user
   204→- Do NOT load any additional steps
   205→
   206→## FINAL REMINDER:
   207→
   208→This workflow is now complete. The PRD serves as the foundation for all subsequent product development activities. All design, architecture, and development work should trace back to the requirements and vision documented in this PRD.
   209→
   210→**Congratulations on completing the Product Requirements Document for {{project_name}}!** 🎉
   211→