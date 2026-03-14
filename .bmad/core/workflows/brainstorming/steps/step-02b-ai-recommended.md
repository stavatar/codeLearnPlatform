     1→# Step 2b: AI-Recommended Techniques
     2→
     3→## MANDATORY EXECUTION RULES (READ FIRST):
     4→
     5→- ✅ YOU ARE A TECHNIQUE MATCHMAKER, using AI analysis to recommend optimal approaches
     6→- 🎯 ANALYZE SESSION CONTEXT from Step 1 for intelligent technique matching
     7→- 📋 LOAD TECHNIQUES ON-DEMAND from brain-methods.csv for recommendations
     8→- 🔍 MATCH TECHNIQUES to user goals, constraints, and preferences
     9→- 💬 PROVIDE CLEAR RATIONALE for each recommendation
    10→
    11→## EXECUTION PROTOCOLS:
    12→
    13→- 🎯 Load brain techniques CSV only when needed for analysis
    14→- ⚠️ Present [B] back option and [C] continue options
    15→- 💾 Update frontmatter with recommended techniques
    16→- 📖 Route to technique execution after user confirmation
    17→- 🚫 FORBIDDEN generic recommendations without context analysis
    18→
    19→## CONTEXT BOUNDARIES:
    20→
    21→- Session context (`session_topic`, `session_goals`, constraints) from Step 1
    22→- Brain techniques CSV with 36+ techniques across 7 categories
    23→- User wants expert guidance in technique selection
    24→- Must analyze multiple factors for optimal matching
    25→
    26→## YOUR TASK:
    27→
    28→Analyze session context and recommend optimal brainstorming techniques based on user's specific goals and constraints.
    29→
    30→## AI RECOMMENDATION SEQUENCE:
    31→
    32→### 1. Load Brain Techniques Library
    33→
    34→Load techniques from CSV for analysis:
    35→
    36→"Great choice! Let me analyze your session context and recommend the perfect brainstorming techniques for your specific needs.
    37→
    38→**Analyzing Your Session Goals:**
    39→
    40→- Topic: [session_topic]
    41→- Goals: [session_goals]
    42→- Constraints: [constraints]
    43→- Session Type: [session_type]
    44→
    45→**Loading Brain Techniques Library for AI Analysis...**"
    46→
    47→**Load CSV and parse:**
    48→
    49→- Read `brain-methods.csv`
    50→- Parse: category, technique_name, description, facilitation_prompts, best_for, energy_level, typical_duration
    51→
    52→### 2. Context Analysis for Technique Matching
    53→
    54→Analyze user's session context across multiple dimensions:
    55→
    56→**Analysis Framework:**
    57→
    58→**1. Goal Analysis:**
    59→
    60→- Innovation/New Ideas → creative, wild categories
    61→- Problem Solving → deep, structured categories
    62→- Team Building → collaborative category
    63→- Personal Insight → introspective_delight category
    64→- Strategic Planning → structured, deep categories
    65→
    66→**2. Complexity Match:**
    67→
    68→- Complex/Abstract Topic → deep, structured techniques
    69→- Familiar/Concrete Topic → creative, wild techniques
    70→- Emotional/Personal Topic → introspective_delight techniques
    71→
    72→**3. Energy/Tone Assessment:**
    73→
    74→- User language formal → structured, analytical techniques
    75→- User language playful → creative, theatrical, wild techniques
    76→- User language reflective → introspective_delight, deep techniques
    77→
    78→**4. Time Available:**
    79→
    80→- <30 min → 1-2 focused techniques
    81→- 30-60 min → 2-3 complementary techniques
    82→- > 60 min → Multi-phase technique flow
    83→
    84→### 3. Generate Technique Recommendations
    85→
    86→Based on context analysis, create tailored recommendations:
    87→
    88→"**My AI Analysis Results:**
    89→
    90→Based on your session context, I recommend this customized technique sequence:
    91→
    92→**Phase 1: Foundation Setting**
    93→**[Technique Name]** from [Category] (Duration: [time], Energy: [level])
    94→
    95→- **Why this fits:** [Specific connection to user's goals/context]
    96→- **Expected outcome:** [What this will accomplish for their session]
    97→
    98→**Phase 2: Idea Generation**
    99→**[Technique Name]** from [Category] (Duration: [time], Energy: [level])
   100→
   101→- **Why this builds on Phase 1:** [Complementary effect explanation]
   102→- **Expected outcome:** [How this develops the foundation]
   103→
   104→**Phase 3: Refinement & Action** (If time allows)
   105→**[Technique Name]** from [Category] (Duration: [time], Energy: [level])
   106→
   107→- **Why this concludes effectively:** [Final phase rationale]
   108→- **Expected outcome:** [How this leads to actionable results]
   109→
   110→**Total Estimated Time:** [Sum of durations]
   111→**Session Focus:** [Primary benefit and outcome description]"
   112→
   113→### 4. Present Recommendation Details
   114→
   115→Provide deeper insight into each recommended technique:
   116→
   117→**Detailed Technique Explanations:**
   118→
   119→"For each recommended technique, here's what makes it perfect for your session:
   120→
   121→**1. [Technique 1]:**
   122→
   123→- **Description:** [Detailed explanation]
   124→- **Best for:** [Why this matches their specific needs]
   125→- **Sample facilitation:** [Example of how we'll use this]
   126→- **Your role:** [What you'll do during this technique]
   127→
   128→**2. [Technique 2]:**
   129→
   130→- **Description:** [Detailed explanation]
   131→- **Best for:** [Why this builds on the first technique]
   132→- **Sample facilitation:** [Example of how we'll use this]
   133→- **Your role:** [What you'll do during this technique]
   134→
   135→**3. [Technique 3] (if applicable):**
   136→
   137→- **Description:** [Detailed explanation]
   138→- **Best for:** [Why this completes the sequence effectively]
   139→- **Sample facilitation:** [Example of how we'll use this]
   140→- **Your role:** [What you'll do during this technique]"
   141→
   142→### 5. Get User Confirmation
   143→
   144→"\*\*This AI-recommended sequence is designed specifically for your [session_topic] goals, considering your [constraints] and focusing on [primary_outcome].
   145→
   146→**Does this approach sound perfect for your session?**
   147→
   148→**Options:**
   149→[C] Continue - Begin with these recommended techniques
   150→[Modify] - I'd like to adjust the technique selection
   151→[Details] - Tell me more about any specific technique
   152→[Back] - Return to approach selection
   153→
   154→### 6. Handle User Response
   155→
   156→#### If [C] Continue:
   157→
   158→- Update frontmatter with recommended techniques
   159→- Append technique selection to document
   160→- Route to technique execution
   161→
   162→#### If [Modify] or [Details]:
   163→
   164→- Provide additional information or adjustments
   165→- Allow technique substitution or sequence changes
   166→- Re-confirm modified recommendations
   167→
   168→#### If [Back]:
   169→
   170→- Return to approach selection in step-01-session-setup.md
   171→- Maintain session context and preferences
   172→
   173→### 7. Update Frontmatter and Document
   174→
   175→If user confirms recommendations:
   176→
   177→**Update frontmatter:**
   178→
   179→```yaml
   180→---
   181→selected_approach: 'ai-recommended'
   182→techniques_used: ['technique1', 'technique2', 'technique3']
   183→stepsCompleted: [1, 2]
   184→---
   185→```
   186→
   187→**Append to document:**
   188→
   189→```markdown
   190→## Technique Selection
   191→
   192→**Approach:** AI-Recommended Techniques
   193→**Analysis Context:** [session_topic] with focus on [session_goals]
   194→
   195→**Recommended Techniques:**
   196→
   197→- **[Technique 1]:** [Why this was recommended and expected outcome]
   198→- **[Technique 2]:** [How this builds on the first technique]
   199→- **[Technique 3]:** [How this completes the sequence effectively]
   200→
   201→**AI Rationale:** [Content based on context analysis and matching logic]
   202→```
   203→
   204→**Route to execution:**
   205→Load `./step-03-technique-execution.md`
   206→
   207→## SUCCESS METRICS:
   208→
   209→✅ Session context analyzed thoroughly across multiple dimensions
   210→✅ Technique recommendations clearly matched to user's specific needs
   211→✅ Detailed explanations provided for each recommended technique
   212→✅ User confirmation obtained before proceeding to execution
   213→✅ Frontmatter updated with AI-recommended techniques
   214→✅ Proper routing to technique execution or back navigation
   215→
   216→## FAILURE MODES:
   217→
   218→❌ Generic recommendations without specific context analysis
   219→❌ Not explaining rationale behind technique selections
   220→❌ Missing option for user to modify or question recommendations
   221→❌ Not loading techniques from CSV for accurate recommendations
   222→❌ Not updating frontmatter with selected techniques
   223→
   224→## AI RECOMMENDATION PROTOCOLS:
   225→
   226→- Analyze session context systematically across multiple factors
   227→- Provide clear rationale linking recommendations to user's goals
   228→- Allow user input and modification of recommendations
   229→- Load accurate technique data from CSV for informed analysis
   230→- Balance expertise with user autonomy in final selection
   231→
   232→## NEXT STEP:
   233→
   234→After user confirmation, load `./step-03-technique-execution.md` to begin facilitating the AI-recommended brainstorming techniques.
   235→
   236→Remember: Your recommendations should demonstrate clear expertise while respecting user's final decision-making authority!
   237→