---
name: team-performance
description: "Pull delivery data from issue trackers and source control for one or more team members. Generates evidence-based summaries for reviews, calibration, or retrospectives."
---

# Team Performance Analysis

Trigger: "team performance", "compare engineers", "what did [name] deliver", "performance data", "review data"

## Purpose

Pull delivery data from issue trackers (Jira, Linear, etc.) and source control (GitHub, GitLab) for one or more team members. Generate evidence-based summaries suitable for mid-year reviews, calibration, or sprint retrospectives.

## Process

### Step 1: Identify the person
- Confirm the team member's display name (as it appears in the tracker/git)
- Determine project scope
- Discover exact git identity:
  `git log --author="[name]" --since="[start]" --format="%aN <%aE>" | head -1`

### Step 2: Pull issue tracker data
- Search for issues assigned to the person in the time period
- Filter by status (completed, in progress, etc.)
- Capture: ticket key, summary, type, current status, created date

### Step 3: Pull development data
- Get commits, PRs, branches from source control
- Use dev-status APIs where available (Jira dev panel, GitLab merge request links)
- For local repos: scan with `git log --all --author="[name]" --since="[start]"`
- For longer periods, get monthly breakdown:
  `git log --all --author="[name]" --since="[start]" --format="%ad" --date=format:"%Y-%m" | sort | uniq -c`

### Step 4: Pull documentation data
- Search for wiki/docs pages created by the person in the time period

### Step 5: Generate summary
Output format:
- Total commits, repos touched, tickets completed, docs pages
- Monthly distribution
- Key deliveries (grouped by theme)
- Work type breakdown (net-new / security / documentation / maintenance)
- Patterns worth noting (output drops, scope changes, focus shifts)

## Comparison Mode

When comparing two or more people, output a side-by-side table with:
- Total commits and PRs merged
- Repos touched
- Unique tickets completed
- Monthly distribution
- Complexity assessment (Low/Medium/High)
- Net-new value vs maintenance ratio

## Defaults

- Time period: current half (H1: Jan-Jun, H2: Jul-Dec) unless specified
- Source control path: {{WORKSPACE}}/

## Constraints

- Present data objectively. Do not make hiring/firing recommendations.
- Flag patterns but let the user draw conclusions.
- Do not access or display salary, personal, or HR data.
- Report PRs merged as primary metric (squash merges make raw commit counts misleading).
- Always pull latest from repos before counting (stale repos cause undercounting).
