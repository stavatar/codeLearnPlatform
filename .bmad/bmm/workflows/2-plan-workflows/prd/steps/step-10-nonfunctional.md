     1→# Step 10: Non-Functional Requirements
     2→
     3→**Progress: Step 10 of 11** - Next: Complete PRD
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on quality attributes that matter for THIS specific product
    14→- 🎯 SELECTIVE: Only document NFRs that actually apply to the product
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating NFR content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to ensure comprehensive quality attributes
    29→- **P (Party Mode)**: Bring technical perspectives to validate NFR completeness
    30→- **C (Continue)**: Save the content to the document and proceed to final step
    31→
    32→## PROTOCOL INTEGRATION:
    33→
    34→- When 'A' selected: Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml
    35→- When 'P' selected: Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md
    36→- PROTOCOLS always return to this step's A/P/C menu
    37→- User accepts/rejects protocol changes before proceeding
    38→
    39→## CONTEXT BOUNDARIES:
    40→
    41→- Current document and frontmatter from previous steps are available
    42→- Functional requirements already defined and will inform NFRs
    43→- Domain and project-type context will guide which NFRs matter
    44→- Focus on specific, measurable quality criteria
    45→
    46→## YOUR TASK:
    47→
    48→Define non-functional requirements that specify quality attributes for the product, focusing only on what matters for THIS specific product.
    49→
    50→## NON-FUNCTIONAL REQUIREMENTS SEQUENCE:
    51→
    52→### 1. Explain NFR Purpose and Scope
    53→
    54→Start by clarifying what NFRs are and why we're selective:
    55→
    56→**NFR Purpose:**
    57→NFRs define HOW WELL the system must perform, not WHAT it must do. They specify quality attributes like performance, security, scalability, etc.
    58→
    59→**Selective Approach:**
    60→We only document NFRs that matter for THIS product. If a category doesn't apply, we skip it entirely. This prevents requirement bloat and focuses on what's actually important.
    61→
    62→### 2. Assess Product Context for NFR Relevance
    63→
    64→Evaluate which NFR categories matter based on product context:
    65→
    66→**Quick Assessment Questions:**
    67→
    68→- **Performance**: Is there user-facing impact of speed?
    69→- **Security**: Are we handling sensitive data or payments?
    70→- **Scalability**: Do we expect rapid user growth?
    71→- **Accessibility**: Are we serving broad public audiences?
    72→- **Integration**: Do we need to connect with other systems?
    73→- **Reliability**: Would downtime cause significant problems?
    74→
    75→### 3. Explore Relevant NFR Categories
    76→
    77→For each relevant category, conduct targeted discovery:
    78→
    79→#### Performance NFRs (If relevant):
    80→
    81→"Let's talk about performance requirements for {{project_name}}.
    82→
    83→**Performance Questions:**
    84→
    85→- What parts of the system need to be fast for users to be successful?
    86→- Are there specific response time expectations?
    87→- What happens if performance is slower than expected?
    88→- Are there concurrent user scenarios we need to support?"
    89→
    90→#### Security NFRs (If relevant):
    91→
    92→"Security is critical for products that handle sensitive information.
    93→
    94→**Security Questions:**
    95→
    96→- What data needs to be protected?
    97→- Who should have access to what?
    98→- What are the security risks we need to mitigate?
    99→- Are there compliance requirements (GDPR, HIPAA, PCI-DSS)?"
   100→
   101→#### Scalability NFRs (If relevant):
   102→
   103→"Scalability matters if we expect growth or have variable demand.
   104→
   105→**Scalability Questions:**
   106→
   107→- How many users do we expect initially? Long-term?
   108→- Are there seasonal or event-based traffic spikes?
   109→- What happens if we exceed our capacity?"
   110→- What growth scenarios should we plan for?"
   111→
   112→#### Accessibility NFRs (If relevant):
   113→
   114→"Accessibility ensures the product works for users with disabilities.
   115→
   116→**Accessibility Questions:**
   117→
   118→- Are we serving users with visual, hearing, or motor impairments?
   119→- Are there legal accessibility requirements (WCAG, Section 508)?
   120→- What accessibility features are most important for our users?"
   121→
   122→#### Integration NFRs (If relevant):
   123→
   124→"Integration requirements matter for products that connect to other systems.
   125→
   126→**Integration Questions:**
   127→
   128→- What external systems do we need to connect with?
   129→- Are there APIs or data formats we must support?
   130→- How reliable do these integrations need to be?"
   131→
   132→### 4. Make NFRs Specific and Measurable
   133→
   134→For each relevant NFR category, ensure criteria are testable:
   135→
   136→**From Vague to Specific:**
   137→
   138→- NOT: "The system should be fast" → "User actions complete within 2 seconds"
   139→- NOT: "The system should be secure" → "All data is encrypted at rest and in transit"
   140→- NOT: "The system should scale" → "System supports 10x user growth with <10% performance degradation"
   141→
   142→### 5. Generate NFR Content (Only Relevant Categories)
   143→
   144→Prepare the content to append to the document:
   145→
   146→#### Content Structure (Dynamic based on relevance):
   147→
   148→When saving to document, append these Level 2 and Level 3 sections (only include sections that are relevant):
   149→
   150→```markdown
   151→## Non-Functional Requirements
   152→
   153→### Performance
   154→
   155→[Performance requirements based on conversation - only include if relevant]
   156→
   157→### Security
   158→
   159→[Security requirements based on conversation - only include if relevant]
   160→
   161→### Scalability
   162→
   163→[Scalability requirements based on conversation - only include if relevant]
   164→
   165→### Accessibility
   166→
   167→[Accessibility requirements based on conversation - only include if relevant]
   168→
   169→### Integration
   170→
   171→[Integration requirements based on conversation - only include if relevant]
   172→```
   173→
   174→### 6. Present Content and Menu
   175→
   176→Show the generated NFR content and present choices:
   177→"I've defined the non-functional requirements that specify how well {{project_name}} needs to perform. I've only included categories that actually matter for this product.
   178→
   179→**Here's what I'll add to the document:**
   180→
   181→[Show the complete NFR content from step 5]
   182→
   183→**Note:** We've skipped categories that don't apply to avoid unnecessary requirements.
   184→
   185→**What would you like to do?**
   186→[A] Advanced Elicitation - Let's ensure we haven't missed critical quality attributes
   187→[P] Party Mode - Bring technical perspectives to validate NFR specifications
   188→[C] Continue - Save this and move to Complete PRD (Step 11 of 11)"
   189→
   190→### 7. Handle Menu Selection
   191→
   192→#### If 'A' (Advanced Elicitation):
   193→
   194→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current NFR content
   195→- Process the enhanced quality attribute insights that come back
   196→- Ask user: "Accept these improvements to the non-functional requirements? (y/n)"
   197→- If yes: Update content with improvements, then return to A/P/C menu
   198→- If no: Keep original content, then return to A/P/C menu
   199→
   200→#### If 'P' (Party Mode):
   201→
   202→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current NFR list
   203→- Process the collaborative technical validation and additions
   204→- Ask user: "Accept these changes to the non-functional requirements? (y/n)"
   205→- If yes: Update content with improvements, then return to A/P/C menu
   206→- If no: Keep original content, then return to A/P/C menu
   207→
   208→#### If 'C' (Continue):
   209→
   210→- Append the final content to `{output_folder}/prd.md`
   211→- Update frontmatter: `stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
   212→- Load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-11-complete.md`
   213→
   214→## APPEND TO DOCUMENT:
   215→
   216→When user selects 'C', append the content directly to the document using the structure from step 5.
   217→
   218→## SUCCESS METRICS:
   219→
   220→✅ Only relevant NFR categories documented (no requirement bloat)
   221→✅ Each NFR is specific and measurable
   222→✅ NFRs connected to actual user needs and business context
   223→✅ Vague requirements converted to testable criteria
   224→✅ Domain-specific compliance requirements included if relevant
   225→✅ A/P/C menu presented and handled correctly
   226→✅ Content properly appended to document when C selected
   227→
   228→## FAILURE MODES:
   229→
   230→❌ Documenting NFR categories that don't apply to the product
   231→❌ Leaving requirements vague and unmeasurable
   232→❌ Not connecting NFRs to actual user or business needs
   233→❌ Missing domain-specific compliance requirements
   234→❌ Creating overly prescriptive technical requirements
   235→❌ Not presenting A/P/C menu after content generation
   236→❌ Appending content without user selecting 'C'
   237→
   238→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   239→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   240→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   241→
   242→## NFR CATEGORY GUIDANCE:
   243→
   244→**Include Performance When:**
   245→
   246→- User-facing response times impact success
   247→- Real-time interactions are critical
   248→- Performance is a competitive differentiator
   249→
   250→**Include Security When:**
   251→
   252→- Handling sensitive user data
   253→- Processing payments or financial information
   254→- Subject to compliance regulations
   255→- Protecting intellectual property
   256→
   257→**Include Scalability When:**
   258→
   259→- Expecting rapid user growth
   260→- Handling variable traffic patterns
   261→- Supporting enterprise-scale usage
   262→- Planning for market expansion
   263→
   264→**Include Accessibility When:**
   265→
   266→- Serving broad public audiences
   267→- Subject to accessibility regulations
   268→- Targeting users with disabilities
   269→- B2B customers with accessibility requirements
   270→
   271→## NEXT STEP:
   272→
   273→After user selects 'C' and content is saved to document, load `{project-root}/.bmad/bmm/workflows/2-plan-workflows/prd/steps/step-11-complete.md` to finalize the PRD and complete the workflow.
   274→
   275→Remember: Do NOT proceed to step-11 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   276→