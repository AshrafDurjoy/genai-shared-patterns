# Fleet Orchestrator

Trigger: "fleet", "orchestrate", "run N agents", "parallel tasks", "batch execute", "wave dispatch", "fleet mode"

## Purpose

Coordinate 10+ work items through batched waves of subagents with a shared task queue, deduplication, dependency resolution, and progress tracking. You specify WHAT needs doing, the fleet handles HOW.

## Architecture

```
 User Intent (spec or task list)
          |
    [Decomposer]  - breaks into atomic tasks
          |
    [Task Queue]  - {{CONFIG_DIR}}/fleet/queue.json
          |
    [Wave Dispatcher]  - max 4 subagents per wave
          |        |        |        |
       [Agent]  [Agent]  [Agent]  [Agent]
          |        |        |        |
    [Results Collector]  - {{CONFIG_DIR}}/fleet/results/
          |
    [Next Wave Selector]  - picks next batch based on deps + priority
          |
    [Completion Gate]  - all tasks done or hard cap reached
          |
    [Synthesis]  - unified output to user
```

## Process

### Step 1: Task Decomposition

Accept input as either:
- A natural language goal ("upgrade all modules to v3.2")
- A structured task list (array of tasks with optional dependencies)
- A ticket tracker epic key (pulls child issues as tasks)

Decompose into atomic tasks. Each task MUST have:
- `id`: unique identifier (t001, t002, ...)
- `description`: one-line summary
- `acceptance`: how to know it's done
- `deps`: list of task IDs that must complete first (empty = no deps)
- `priority`: 1 (critical) to 5 (nice-to-have)
- `type`: implement | verify | research | review
- `scope`: file paths or repo names this task touches

### Step 2: Queue Initialization

Write task queue to `{{CONFIG_DIR}}/fleet/queue.json`:
```json
{
  "fleet_id": "fleet-<timestamp>",
  "goal": "<user's goal>",
  "created": "<ISO timestamp>",
  "status": "running",
  "tasks": [...],
  "waves_completed": 0,
  "hard_cap": 5
}
```

Create `{{CONFIG_DIR}}/fleet/results/` directory for wave outputs.

### Step 3: Wave Planning

Select next wave (max 4 tasks) using:
1. All dependencies satisfied (completed tasks)
2. No scope conflicts (two tasks touching same files = serialize them)
3. Highest priority first
4. Mix task types when possible (don't send 4 research tasks together)

### Step 4: Wave Dispatch

For each wave:
1. Package context per task (relevant_context with scope files, acceptance criteria, constraints)
2. Dispatch up to 4 subagents simultaneously
3. Each subagent gets:
   - Task description and acceptance criteria
   - Relevant file content (summarised, not raw dumps)
   - Constraints (what NOT to touch)
   - Output format: `{"task_id": "...", "status": "pass|fail|partial", "output": "...", "files_modified": [...], "blockers": [...]}`

### Step 5: Wave Collection

After each wave completes:
1. Parse subagent outputs
2. Write to `{{CONFIG_DIR}}/fleet/results/wave-{N}.json`
3. Update queue.json (mark completed, update deps)
4. Log metrics: `{{CONFIG_DIR}}/fleet/metrics.json` (duration per task, token estimate, pass rate)
5. Check for conflicts between wave outputs (two agents modified same file)

### Step 6: Conflict Resolution

If conflicts detected:
- Read both versions of conflicting files
- Determine which change takes precedence (later dep wins, or merge if compatible)
- Flag unresolvable conflicts for human decision

### Step 7: Iteration

Repeat Steps 3-6 until:
- All tasks status = pass (success)
- Hard cap waves reached (report remaining)
- 2 consecutive waves with 0 progress (stuck, escalate to user)

### Step 8: Synthesis

Generate fleet report:
```
Fleet: <fleet_id>
Goal: <goal>
Waves: N completed
Tasks: X/Y passed, Z failed, W skipped
Duration: estimated from wave timings
Files modified: [list]
Blockers: [if any]
```

Apply all file modifications. Run verification gate on final state.

## Task Types

| Type | Subagent Instructions | Verification |
|------|----------------------|--------------|
| implement | Write code, modify files, return diff summary | Build + test |
| verify | Check existing code against criteria, report pass/fail | N/A (is the verification) |
| research | Investigate options, return findings summary (no file changes) | Relevance check |
| review | Review another task's output, find flaws | Cross-reference with acceptance |

## Scaling Patterns

### Sequential Dependency Chain
```
t001 - t002 - t003 (each depends on prior)
Waves: [t001], [t002], [t003] = 3 waves
```

### Wide Parallel
```
t001, t002, t003, t004 (no deps)
Wave: [t001, t002, t003, t004] = 1 wave
```

### Diamond
```
t001 - t002, t003 (parallel) - t004 (depends on both)
Waves: [t001], [t002, t003], [t004] = 3 waves
```

### Mixed (10+ tasks)
```
Research phase: 4 parallel research tasks
Implement phase: 4 parallel implement tasks (using research results)
Verify phase: 2 parallel verify tasks
Review phase: 1 final review
Waves: 4 total, 11 tasks
```

## Hard Caps

- Max waves per fleet: 5 (override with `--waves N`)
- Max tasks per fleet: 20 (beyond this, break into sub-fleets)
- Max retries per task: 1 (if fails twice, mark blocked)
- Scope conflict = serialize (never parallel on same file)

## Recovery

If a wave partially fails:
- Completed tasks stay completed
- Failed tasks get ONE retry in next wave with error context
- If retry fails: mark as `blocked`, report to user, continue with non-dependent tasks

If session ends mid-fleet:
- Queue state persists in `{{CONFIG_DIR}}/fleet/queue.json`
- Resume with: "resume fleet" (reads queue, picks up from last completed wave)

## Constraints

- Never dispatch a wave without checking dependency satisfaction
- Never run 2 tasks that touch the same file in the same wave
- Always write queue state before dispatching (crash recovery)
- If goal is ambiguous, ask for clarification BEFORE decomposing
- Subagent instructions must be self-contained (no "see above")
- Results flow UP (subagent to orchestrator), never sideways (agent to agent)
