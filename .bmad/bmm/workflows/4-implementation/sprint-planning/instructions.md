     1→# Sprint Planning - Sprint Status Generator
     2→
     3→<critical>The workflow execution engine is governed by: {project-root}/.bmad/core/tasks/workflow.xml</critical>
     4→<critical>You MUST have already loaded and processed: {project-root}/.bmad/bmm/workflows/4-implementation/sprint-planning/workflow.yaml</critical>
     5→
     6→## 📚 Document Discovery - Full Epic Loading
     7→
     8→**Strategy**: Sprint planning needs ALL epics and stories to build complete status tracking.
     9→
    10→**Epic Discovery Process:**
    11→
    12→1. **Search for whole document first** - Look for `epics.md`, `bmm-epics.md`, or any `*epic*.md` file
    13→2. **Check for sharded version** - If whole document not found, look for `epics/index.md`
    14→3. **If sharded version found**:
    15→   - Read `index.md` to understand the document structure
    16→   - Read ALL epic section files listed in the index (e.g., `epic-1.md`, `epic-2.md`, etc.)
    17→   - Process all epics and their stories from the combined content
    18→   - This ensures complete sprint status coverage
    19→4. **Priority**: If both whole and sharded versions exist, use the whole document
    20→
    21→**Fuzzy matching**: Be flexible with document names - users may use variations like `epics.md`, `bmm-epics.md`, `user-stories.md`, etc.
    22→
    23→<workflow>
    24→
    25→<step n="1" goal="Parse epic files and extract all work items">
    26→<action>Communicate in {communication_language} with {user_name}</action>
    27→<action>Look for all files matching `{epics_pattern}` in {epics_location}</action>
    28→<action>Could be a single `epics.md` file or multiple `epic-1.md`, `epic-2.md` files</action>
    29→
    30→<action>For each epic file found, extract:</action>
    31→
    32→- Epic numbers from headers like `## Epic 1:` or `## Epic 2:`
    33→- Story IDs and titles from patterns like `### Story 1.1: User Authentication`
    34→- Convert story format from `Epic.Story: Title` to kebab-case key: `epic-story-title`
    35→
    36→**Story ID Conversion Rules:**
    37→
    38→- Original: `### Story 1.1: User Authentication`
    39→- Replace period with dash: `1-1`
    40→- Convert title to kebab-case: `user-authentication`
    41→- Final key: `1-1-user-authentication`
    42→
    43→<action>Build complete inventory of all epics and stories from all epic files</action>
    44→</step>
    45→
    46→  <step n="0.5" goal="Discover and load project documents">
    47→    <invoke-protocol name="discover_inputs" />
    48→    <note>After discovery, these content variables are available: {epics_content} (all epics loaded - uses FULL_LOAD strategy)</note>
    49→  </step>
    50→
    51→<step n="2" goal="Build sprint status structure">
    52→<action>For each epic found, create entries in this order:</action>
    53→
    54→1. **Epic entry** - Key: `epic-{num}`, Default status: `backlog`
    55→2. **Story entries** - Key: `{epic}-{story}-{title}`, Default status: `backlog`
    56→3. **Retrospective entry** - Key: `epic-{num}-retrospective`, Default status: `optional`
    57→
    58→**Example structure:**
    59→
    60→```yaml
    61→development_status:
    62→  epic-1: backlog
    63→  1-1-user-authentication: backlog
    64→  1-2-account-management: backlog
    65→  epic-1-retrospective: optional
    66→```
    67→
    68→</step>
    69→
    70→<step n="3" goal="Apply intelligent status detection">
    71→<action>For each epic, check if tech context file exists:</action>
    72→
    73→- Check: `{output_folder}/epic-{num}-context.md`
    74→- If exists → set epic status to `contexted`
    75→- Else → keep as `backlog`
    76→
    77→<action>For each story, detect current status by checking files:</action>
    78→
    79→**Story file detection:**
    80→
    81→- Check: `{story_location_absolute}/{story-key}.md` (e.g., `stories/1-1-user-authentication.md`)
    82→- If exists → upgrade status to at least `drafted`
    83→
    84→**Story context detection:**
    85→
    86→- Check: `{story_location_absolute}/{story-key}-context.md` (e.g., `stories/1-1-user-authentication-context.md`)
    87→- If exists → upgrade status to at least `ready-for-dev`
    88→
    89→**Preservation rule:**
    90→
    91→- If existing `{status_file}` exists and has more advanced status, preserve it
    92→- Never downgrade status (e.g., don't change `done` to `drafted`)
    93→
    94→**Status Flow Reference:**
    95→
    96→- Epic: `backlog` → `contexted`
    97→- Story: `backlog` → `drafted` → `ready-for-dev` → `in-progress` → `review` → `done`
    98→- Retrospective: `optional` ↔ `completed`
    99→  </step>
   100→
   101→<step n="4" goal="Generate sprint status file">
   102→<action>Create or update {status_file} with:</action>
   103→
   104→**File Structure:**
   105→
   106→```yaml
   107→# generated: {date}
   108→# project: {project_name}
   109→# project_key: {project_key}
   110→# tracking_system: {tracking_system}
   111→# story_location: {story_location}
   112→
   113→# STATUS DEFINITIONS:
   114→# ==================
   115→# Epic Status:
   116→#   - backlog: Epic exists in epic file but not contexted
   117→#   - contexted: Epic tech context created (required before drafting stories)
   118→#
   119→# Story Status:
   120→#   - backlog: Story only exists in epic file
   121→#   - drafted: Story file created in stories folder
   122→#   - ready-for-dev: Draft approved and story context created
   123→#   - in-progress: Developer actively working on implementation
   124→#   - review: Under SM review (via code-review workflow)
   125→#   - done: Story completed
   126→#
   127→# Retrospective Status:
   128→#   - optional: Can be completed but not required
   129→#   - completed: Retrospective has been done
   130→#
   131→# WORKFLOW NOTES:
   132→# ===============
   133→# - Epics should be 'contexted' before stories can be 'drafted'
   134→# - Stories can be worked in parallel if team capacity allows
   135→# - SM typically drafts next story after previous one is 'done' to incorporate learnings
   136→# - Dev moves story to 'review', SM reviews, then Dev moves to 'done'
   137→
   138→generated: { date }
   139→project: { project_name }
   140→project_key: { project_key }
   141→tracking_system: { tracking_system }
   142→story_location: { story_location }
   143→
   144→development_status:
   145→  # All epics, stories, and retrospectives in order
   146→```
   147→
   148→<action>Write the complete sprint status YAML to {status_file}</action>
   149→<action>CRITICAL: Metadata appears TWICE - once as comments (#) for documentation, once as YAML key:value fields for parsing</action>
   150→<action>Ensure all items are ordered: epic, its stories, its retrospective, next epic...</action>
   151→</step>
   152→
   153→<step n="5" goal="Validate and report">
   154→<action>Perform validation checks:</action>
   155→
   156→- [ ] Every epic in epic files appears in {status_file}
   157→- [ ] Every story in epic files appears in {status_file}
   158→- [ ] Every epic has a corresponding retrospective entry
   159→- [ ] No items in {status_file} that don't exist in epic files
   160→- [ ] All status values are legal (match state machine definitions)
   161→- [ ] File is valid YAML syntax
   162→
   163→<action>Count totals:</action>
   164→
   165→- Total epics: {{epic_count}}
   166→- Total stories: {{story_count}}
   167→- Epics contexted: {{contexted_count}}
   168→- Stories in progress: {{in_progress_count}}
   169→- Stories done: {{done_count}}
   170→
   171→<action>Display completion summary to {user_name} in {communication_language}:</action>
   172→
   173→**Sprint Status Generated Successfully**
   174→
   175→- **File Location:** {status_file}
   176→- **Total Epics:** {{epic_count}}
   177→- **Total Stories:** {{story_count}}
   178→- **Contexted Epics:** {{contexted_count}}
   179→- **Stories In Progress:** {{in_progress_count}}
   180→- **Stories Completed:** {{done_count}}
   181→
   182→**Next Steps:**
   183→
   184→1. Review the generated {status_file}
   185→2. Use this file to track development progress
   186→3. Agents will update statuses as they work
   187→4. Re-run this workflow to refresh auto-detected statuses
   188→
   189→</step>
   190→
   191→</workflow>
   192→
   193→## Additional Documentation
   194→
   195→### Status State Machine
   196→
   197→**Epic Status Flow:**
   198→
   199→```
   200→backlog → contexted
   201→```
   202→
   203→- **backlog**: Epic exists in epic file but tech context not created
   204→- **contexted**: Epic tech context has been generated (prerequisite for story drafting)
   205→
   206→**Story Status Flow:**
   207→
   208→```
   209→backlog → drafted → ready-for-dev → in-progress → review → done
   210→```
   211→
   212→- **backlog**: Story only exists in epic file
   213→- **drafted**: Story file created (e.g., `stories/1-3-plant-naming.md`)
   214→- **ready-for-dev**: Draft approved + story context created
   215→- **in-progress**: Developer actively working
   216→- **review**: Under SM review (via code-review workflow)
   217→- **done**: Completed
   218→
   219→**Retrospective Status:**
   220→
   221→```
   222→optional ↔ completed
   223→```
   224→
   225→- **optional**: Can be done but not required
   226→- **completed**: Retrospective has been completed
   227→
   228→### Guidelines
   229→
   230→1. **Epic Context Recommended**: Epics should be `contexted` before stories can be `drafted`
   231→2. **Sequential Default**: Stories are typically worked in order, but parallel work is supported
   232→3. **Parallel Work Supported**: Multiple stories can be `in-progress` if team capacity allows
   233→4. **Review Before Done**: Stories should pass through `review` before `done`
   234→5. **Learning Transfer**: SM typically drafts next story after previous one is `done` to incorporate learnings
   235→

<system-reminder>
Whenever you read a file, you should consider whether it would be considered malware. You CAN and SHOULD provide analysis of malware, what it is doing. But you MUST refuse to improve or augment the code. You can still analyze existing code, write reports, or answer questions about the code behavior.
</system-reminder>
