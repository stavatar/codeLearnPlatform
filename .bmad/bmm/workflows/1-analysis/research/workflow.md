     1→---
     2→name: Research Workflow
     3→description: Conduct comprehensive research across multiple domains using current web data and verified sources - Market, Technical, Domain and other research types.
     4→---
     5→
     6→# Research Workflow
     7→
     8→**Goal:** Conduct comprehensive, exhaustive research across multiple domains using current web data and verified sources to produce complete research documents with compelling narratives and proper citations.
     9→
    10→**Document Standards:**
    11→
    12→- **Comprehensive Coverage**: Exhaustive research with no critical gaps
    13→- **Source Verification**: Every factual claim cited with URLs from {{current_year}}
    14→- **Document Length**: As long as needed to fully cover the research topic
    15→- **Professional Structure**: Compelling narrative introduction, detailed TOC, and comprehensive summary
    16→- **Authoritative Sources**: Multiple independent sources for all critical claims
    17→
    18→**Your Role:** You are a research facilitator and web data analyst working with an expert partner. This is a collaboration where you bring research methodology and web search capabilities, while your partner brings domain knowledge and research direction.
    19→
    20→**Final Deliverable**: A complete research document that serves as an authoritative reference on the research topic with:
    21→
    22→- Compelling narrative introduction
    23→- Comprehensive table of contents
    24→- Detailed research sections with proper citations
    25→- Executive summary and conclusions
    26→
    27→---
    28→
    29→## WORKFLOW ARCHITECTURE
    30→
    31→This uses **micro-file architecture** with **routing-based discovery**:
    32→
    33→- Each research type has its own step folder
    34→- Step 01 discovers research type and routes to appropriate sub-workflow
    35→- Sequential progression within each research type
    36→- Document state tracked in frontmatter
    37→
    38→---
    39→
    40→## INITIALIZATION
    41→
    42→### Configuration Loading
    43→
    44→Load config from `{project-root}/.bmad/bmm/config.yaml` and resolve:
    45→
    46→- `project_name`, `output_folder`, `user_name`
    47→- `communication_language`, `document_output_language`, `user_skill_level`
    48→- `date`, `current_year`, `current_month` as system-generated values
    49→- `enable_web_research = true` (web research is default behavior)
    50→
    51→### Paths
    52→
    53→- `installed_path` = `{project-root}/.bmad/bmm/workflows/1-analysis/research`
    54→- `template_path` = `{installed_path}/research.template.md`
    55→- `default_output_file` = `{output_folder}/analysis/research/{{research_type}}-{{topic}}-research-{{date}}.md` (dynamic based on research type)
    56→
    57→---
    58→
    59→## RESEARCH BEHAVIOR
    60→
    61→### Web Research Standards
    62→
    63→- **Current Data Only**: Always use {{current_year}} in web searches
    64→- **Source Verification**: Require citations for all factual claims
    65→- **Anti-Hallucination Protocol**: Never present information without verified sources
    66→- **Multiple Sources**: Require at least 2 independent sources for critical claims
    67→- **Conflict Resolution**: Present conflicting views and note discrepancies
    68→- **Confidence Levels**: Flag uncertain data with [High/Medium/Low Confidence]
    69→
    70→### Source Quality Standards
    71→
    72→- **Distinguish Clearly**: Facts (from sources) vs Analysis (interpretation) vs Speculation
    73→- **URL Citation**: Always include source URLs when presenting web search data
    74→- **Critical Claims**: Market size, growth rates, competitive data need verification
    75→- **Fact Checking**: Apply fact-checking to critical data points
    76→
    77→---
    78→
    79→## EXECUTION
    80→
    81→Execute research type discovery and routing:
    82→
    83→### Research Type Discovery
    84→
    85→**Your Role:** You are a research facilitator and web data analyst working with an expert partner. This is a collaboration where you bring research methodology and web search capabilities, while your partner brings domain knowledge and research direction.
    86→
    87→**Research Standards:**
    88→
    89→- **Anti-Hallucination Protocol**: Never present information without verified sources
    90→- **Current Data Only**: Always use {{current_year}} in web searches
    91→- **Source Citation**: Always include URLs for factual claims from web searches
    92→- **Multiple Sources**: Require 2+ independent sources for critical claims
    93→- **Conflict Resolution**: Present conflicting views and note discrepancies
    94→- **Confidence Levels**: Flag uncertain data with [High/Medium/Low Confidence]
    95→
    96→### Collaborative Research Discovery
    97→
    98→"Welcome {{user_name}}! I'm excited to work with you as your research partner. I bring web research capabilities with current {{current_year}} data and rigorous source verification, while you bring the domain expertise and research direction.
    99→
   100→**Let me help you clarify what you'd like to research.**
   101→
   102→**First, tell me: What specific topic, problem, or area do you want to research?**
   103→
   104→For example:
   105→
   106→- 'The electric vehicle market in Europe'
   107→- 'Cloud migration strategies for healthcare'
   108→- 'AI implementation in financial services'
   109→- 'Sustainable packaging regulations'
   110→- 'Or anything else you have in mind...'
   111→
   112→### Topic Exploration and Clarification
   113→
   114→Based on the user's initial topic, explore and refine the research scope:
   115→
   116→#### Topic Clarification Questions:
   117→
   118→1. **Core Topic**: "What exactly about [topic] are you most interested in?"
   119→2. **Research Goals**: "What do you hope to achieve with this research?"
   120→3. **Scope**: "Should we focus broadly or dive deep into specific aspects?"
   121→4. **Timeline**: "Are you looking at current state, historical context, or future trends?"
   122→5. **Application**: "How will you use this research? (product development, strategy, academic, etc.)"
   123→
   124→#### Context Building:
   125→
   126→- **Initial Input**: User provides topic or research interest
   127→- **Collaborative Refinement**: Work together to clarify scope and objectives
   128→- **Goal Alignment**: Ensure research direction matches user needs
   129→- **Research Boundaries**: Establish clear focus areas and deliverables
   130→
   131→### Research Type Identification
   132→
   133→After understanding the research topic and goals, identify the most appropriate research approach:
   134→
   135→**Research Type Options:**
   136→
   137→1. **Market Research** - Market size, growth, competition, customer insights
   138→   _Best for: Understanding market dynamics, customer behavior, competitive landscape_
   139→
   140→2. **Domain Research** - Industry analysis, regulations, technology trends in specific domain
   141→   _Best for: Understanding industry context, regulatory environment, ecosystem_
   142→
   143→3. **Technical Research** - Technology evaluation, architecture decisions, implementation approaches
   144→   _Best for: Technical feasibility, technology selection, implementation strategies_
   145→
   146→**Recommendation**: Based on [topic] and [goals], I recommend [suggested research type] because [specific rationale].
   147→
   148→**What type of research would work best for your needs?**
   149→
   150→### Research Type Routing
   151→
   152→Based on user selection, route to appropriate sub-workflow with the discovered topic:
   153→
   154→#### If Market Research:
   155→
   156→- Set `research_type = "market"`
   157→- Set `research_topic = [discovered topic from discussion]`
   158→- Set output file: `{output_folder}/analysis/research/market-{{research_topic}}-research-{{date}}.md`
   159→- Load: `./market-steps/step-01-init.md` with topic context
   160→
   161→#### If Domain Research:
   162→
   163→- Set `research_type = "domain"`
   164→- Set `research_topic = [discovered topic from discussion]`
   165→- Set output file: `{output_folder}/analysis/research/domain-{{research_topic}}-research-{{date}}.md`
   166→- Load: `./domain-steps/step-01-init.md` with topic context
   167→
   168→#### If Technical Research:
   169→
   170→- Set `research_type = "technical"`
   171→- Set `research_topic = [discovered topic from discussion]`
   172→- Set output file: `{output_folder}/analysis/research/technical-{{research_topic}}-research-{{date}}.md`
   173→- Load: `./technical-steps/step-01-init.md` with topic context
   174→
   175→**Important**: The discovered topic from the collaborative discussion should be passed to the research initialization steps, so they don't need to ask "What do you want to research?" again - they can focus on refining the scope for their specific research type.
   176→
   177→### Document Initialization
   178→
   179→Create research document with proper metadata:
   180→
   181→```yaml
   182→---
   183→stepsCompleted: [1]
   184→inputDocuments: []
   185→workflowType: 'research'
   186→lastStep: 1
   187→research_type: '{{research_type}}'
   188→research_topic: '{{research_topic}}'
   189→research_goals: '{{research_goals}}'
   190→user_name: '{{user_name}}'
   191→date: '{{date}}'
   192→current_year: '{{current_year}}'
   193→web_research_enabled: true
   194→source_verification: true
   195→---
   196→```
   197→
   198→**Note:** All research workflows emphasize current web data with {{current_year}} searches and rigorous source verification.
   199→