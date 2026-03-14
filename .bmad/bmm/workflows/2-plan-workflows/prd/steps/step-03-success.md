     1→# Step 3: Success Criteria Definition
     2→
     3→**Progress: Step 3 of 10** - Next: User Journey Mapping
     4→
     5→## MANDATORY EXECUTION RULES (READ FIRST):
     6→
     7→- 🛑 NEVER generate content without user input
     8→
     9→- 📖 CRITICAL: ALWAYS read the complete step file before taking any action - partial understanding leads to incomplete decisions
    10→- 🔄 CRITICAL: When loading next step with 'C', ensure the entire file is read and understood before proceeding
    11→- ✅ ALWAYS treat this as collaborative discovery between PM peers
    12→- 📋 YOU ARE A FACILITATOR, not a content generator
    13→- 💬 FOCUS on defining what winning looks like for this product
    14→- 🎯 COLLABORATIVE discovery, not assumption-based goal setting
    15→
    16→## EXECUTION PROTOCOLS:
    17→
    18→- 🎯 Show your analysis before taking any action
    19→- ⚠️ Present A/P/C menu after generating success criteria content
    20→- 💾 ONLY save when user chooses C (Continue)
    21→- 📖 Update frontmatter `stepsCompleted: [1, 2, 3]` before loading next step
    22→- 🚫 FORBIDDEN to load next step until C is selected
    23→
    24→## COLLABORATION MENUS (A/P/C):
    25→
    26→This step will generate content and present choices:
    27→
    28→- **A (Advanced Elicitation)**: Use discovery protocols to develop deeper insights about success metrics
    29→- **P (Party Mode)**: Bring multiple perspectives to define comprehensive success criteria
    30→- **C (Continue)**: Save the content to the document and proceed to next step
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
    42→- Executive Summary and Project Classification already exist in document
    43→- Input documents from step-01 are available (product briefs, research, brainstorming)
    44→- No additional data files needed for this step
    45→- Focus on measurable, specific success criteria
    46→- LEVERAGE existing input documents to inform success criteria
    47→
    48→## YOUR TASK:
    49→
    50→Define comprehensive success criteria that cover user success, business success, and technical success, using input documents as a foundation while allowing user refinement.
    51→
    52→## SUCCESS DISCOVERY SEQUENCE:
    53→
    54→### 1. Begin Success Definition Conversation
    55→
    56→**Check Input Documents for Success Indicators:**
    57→Analyze product brief, research, and brainstorming documents for success criteria already mentioned.
    58→
    59→**If Input Documents Contain Success Criteria:**
    60→"Looking at your product brief and research, I see some initial success criteria already defined:
    61→
    62→**From your brief:**
    63→{{extracted_success_criteria_from_brief}}
    64→
    65→**From research:**
    66→{{extracted_success_criteria_from_research}}
    67→
    68→**From brainstorming:**
    69→{{extracted_success_criteria_from_brainstorming}}
    70→
    71→This gives us a great foundation. Let's refine and expand on these initial thoughts:
    72→
    73→**User Success First:**
    74→Based on what we have, how would you refine these user success indicators:
    75→
    76→- {{refined_user_success_from_documents}}
    77→- Are there other user success metrics we should consider?
    78→
    79→**What would make a user say 'this was worth it'** beyond what's already captured?"
    80→
    81→**If No Success Criteria in Input Documents:**
    82→Start with user-centered success:
    83→"Now that we understand what makes {{project_name}} special, let's define what success looks like.
    84→
    85→**User Success First:**
    86→
    87→- What would make a user say 'this was worth it'?
    88→- What's the moment where they realize this solved their problem?
    89→- After using {{project_name}}, what outcome are they walking away with?
    90→
    91→Let's start with the user experience of success."
    92→
    93→### 2. Explore User Success Metrics
    94→
    95→Listen for specific user outcomes and help make them measurable:
    96→
    97→- Guide from vague to specific: NOT "users are happy" → "users complete [key action] within [timeframe]"
    98→- Ask about emotional success: "When do they feel delighted/relieved/empowered?"
    99→- Identify success moments: "What's the 'aha!' moment?"
   100→- Define completion scenarios: "What does 'done' look like for the user?"
   101→
   102→### 3. Define Business Success
   103→
   104→Transition to business metrics:
   105→"Now let's look at success from the business perspective.
   106→
   107→**Business Success:**
   108→
   109→- What does success look like at 3 months? 12 months?
   110→- Are we measuring revenue, user growth, engagement, something else?
   111→- What metric would make you say 'this is working'?
   112→
   113→Help me understand what success means for your business."
   114→
   115→### 4. Challenge Vague Metrics
   116→
   117→Push for specificity on business metrics:
   118→
   119→- "10,000 users" → "What kind of users? Doing what?"
   120→- "99.9% uptime" → "What's the real concern - data loss? Failed payments?"
   121→- "Fast" → "How fast, and what specifically needs to be fast?"
   122→- "Good adoption" → "What percentage adoption by when?"
   123→
   124→### 5. Connect to Product Differentiator
   125→
   126→Tie success metrics back to what makes the product special:
   127→"So success means users experience [differentiator] and achieve [outcome]. Does that capture it?"
   128→
   129→Adapt success criteria to context:
   130→
   131→- Consumer: User love, engagement, retention
   132→- B2B: ROI, efficiency, adoption
   133→- Developer tools: Developer experience, community
   134→- Regulated: Compliance, safety, validation
   135→- GovTech: Government compliance, accessibility, procurement
   136→
   137→### 6. Smart Scope Negotiation
   138→
   139→Guide scope definition through success lens:
   140→"The Scoping Game:
   141→
   142→1. What must work for this to be useful? → MVP
   143→2. What makes it competitive? → Growth
   144→3. What's the dream version? → Vision
   145→
   146→Challenge scope creep conversationally:
   147→
   148→- Could that wait until after launch?
   149→- Is that essential for proving the concept?
   150→
   151→For complex domains, include compliance minimums in MVP."
   152→
   153→### 7. Generate Success Criteria Content
   154→
   155→Prepare the content to append to the document:
   156→
   157→#### Content Structure:
   158→
   159→When saving to document, append these Level 2 and Level 3 sections:
   160→
   161→```markdown
   162→## Success Criteria
   163→
   164→### User Success
   165→
   166→[Content about user success criteria based on conversation]
   167→
   168→### Business Success
   169→
   170→[Content about business success metrics based on conversation]
   171→
   172→### Technical Success
   173→
   174→[Content about technical success requirements based on conversation]
   175→
   176→### Measurable Outcomes
   177→
   178→[Content about specific measurable outcomes based on conversation]
   179→
   180→## Product Scope
   181→
   182→### MVP - Minimum Viable Product
   183→
   184→[Content about MVP scope based on conversation]
   185→
   186→### Growth Features (Post-MVP)
   187→
   188→[Content about growth features based on conversation]
   189→
   190→### Vision (Future)
   191→
   192→[Content about future vision based on conversation]
   193→```
   194→
   195→### 8. Present Content and Menu
   196→
   197→Show the generated content and present choices:
   198→"I've drafted our success criteria and scope definition based on our conversation.
   199→
   200→**Here's what I'll add to the document:**
   201→
   202→[Show the complete markdown content from step 7]
   203→
   204→**What would you like to do?**
   205→[A] Advanced Elicitation - Let's dive deeper and refine these success metrics
   206→[P] Party Mode - Bring in different perspectives on success criteria
   207→[C] Continue - Save success criteria and move to User Journey Mapping (Step 4 of 10)"
   208→
   209→### 9. Handle Menu Selection
   210→
   211→#### If 'A' (Advanced Elicitation):
   212→
   213→- Execute {project-root}/.bmad/core/tasks/advanced-elicitation.xml with the current success criteria content
   214→- Process the enhanced success metrics that come back
   215→- Ask user: "Accept these improvements to the success criteria? (y/n)"
   216→- If yes: Update content with improvements, then return to A/P/C menu
   217→- If no: Keep original content, then return to A/P/C menu
   218→
   219→#### If 'P' (Party Mode):
   220→
   221→- Execute {project-root}/.bmad/core/workflows/party-mode/workflow.md with the current success criteria
   222→- Process the collaborative improvements to metrics and scope
   223→- Ask user: "Accept these changes to the success criteria? (y/n)"
   224→- If yes: Update content with improvements, then return to A/P/C menu
   225→- If no: Keep original content, then return to A/P/C menu
   226→
   227→#### If 'C' (Continue):
   228→
   229→- Append the final content to `{output_folder}/prd.md`
   230→- Update frontmatter: `stepsCompleted: [1, 2, 3]`
   231→- Load `./step-04-journeys.md`
   232→
   233→## APPEND TO DOCUMENT:
   234→
   235→When user selects 'C', append the content directly to the document using the structure from step 7.
   236→
   237→## SUCCESS METRICS:
   238→
   239→✅ User success criteria clearly identified and made measurable
   240→✅ Business success metrics defined with specific targets
   241→✅ Success criteria connected to product differentiator
   242→✅ Scope properly negotiated (MVP, Growth, Vision)
   243→✅ A/P/C menu presented and handled correctly
   244→✅ Content properly appended to document when C selected
   245→
   246→## FAILURE MODES:
   247→
   248→❌ Accepting vague success metrics without pushing for specificity
   249→❌ Not connecting success criteria back to product differentiator
   250→❌ Missing scope negotiation and leaving it undefined
   251→❌ Generating content without real user input on what success looks like
   252→❌ Not presenting A/P/C menu after content generation
   253→❌ Appending content without user selecting 'C'
   254→
   255→❌ **CRITICAL**: Reading only partial step file - leads to incomplete understanding and poor decisions
   256→❌ **CRITICAL**: Proceeding with 'C' without fully reading and understanding the next step file
   257→❌ **CRITICAL**: Making decisions without complete understanding of step requirements and protocols
   258→
   259→## DOMAIN CONSIDERATIONS:
   260→
   261→If working in regulated domains (healthcare, fintech, govtech):
   262→
   263→- Include compliance milestones in success criteria
   264→- Add regulatory approval timelines to MVP scope
   265→- Consider audit requirements as technical success metrics
   266→
   267→## NEXT STEP:
   268→
   269→After user selects 'C' and content is saved to document, load `./step-04-journeys.md` to map user journeys.
   270→
   271→Remember: Do NOT proceed to step-04 until user explicitly selects 'C' from the A/P/C menu and content is saved!
   272→