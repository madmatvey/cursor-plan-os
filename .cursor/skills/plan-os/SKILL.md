---
name: plan-os
description: >-
  Orchestrate the PlanOS 7-phase planning workflow. Routes to the correct phase
  skill based on current plan state. Use when starting a new plan, continuing
  an existing plan, checking plan status, or when the user says "next phase",
  "start a new plan", "plan status", or "continue plan".
---

# PlanOS Orchestrator

Route planning sessions to the correct phase skill. Manage plan directory state.

## Trigger Words

- "start a new plan for ..."
- "next phase"
- "continue plan"
- "plan status"
- "what phase am I on"
- "plan os"

## Phase Map

| Phase | Skill | File |
|-------|-------|------|
| 0 | plan-intake | `00-intake.md` |
| 1 | plan-context | `01-context.md` |
| 2 | plan-challenge | `02-challenge.md` |
| 3 | plan-requirements | `03-requirements.md` |
| 4 | plan-implementation | `04-implementation.md` |
| 5 | plan-validate | `05-validation.md` |
| 6 | plan-deepen | `06-deep-dive.md` |
| 7 | plan-handoff | `07-handoff.md` |

## Lightweight Paths (Phase Skipping)

Read mode from `00-intake.md` (`## Mode` section):

| Mode | Skip |
|------|------|
| Bugfix | Phases 1, 5, 6 |
| Spike | Phases 5, 6 |
| Feature / Refactor / Greenfield | None |

## Workflow

### Starting a New Plan

1. Ask for plan name if not provided (slug format, e.g., `auth-password-reset`)
2. Create directory `plans/<name>/`
3. Create `plans/<name>/STATUS.yaml` with initial state (see format below)
4. Run the `plan-intake` skill

### Continuing a Plan

1. Identify plan name — check if the user specified it, or list `plans/` to find recent plans
2. Read `plans/<name>/STATUS.yaml`
3. Identify `current_phase`
4. Run the skill for that phase

### Checking Status

1. Read `plans/<name>/STATUS.yaml`
2. List all phase files present in `plans/<name>/`
3. Output a phase checklist showing completed vs pending phases

## STATUS.yaml Format

```yaml
plan: <name>
mode: <Feature|Greenfield|Bugfix|Refactor|Spike>
current_phase: <0-7>
created: <ISO date>
phases:
  0:
    status: <pending|complete>
    completed: <ISO date or null>
  1:
    status: <pending|complete>
    completed: null
  2:
    status: <pending|complete>
    completed: null
  3:
    status: <pending|complete>
    completed: null
  4:
    status: <pending|complete>
    completed: null
  5:
    status: <pending|complete>
    completed: null
  6:
    status: <pending|complete>
    completed: null
  7:
    status: <pending|complete>
    completed: null
```

## After Each Phase Completes

1. Update `STATUS.yaml`: mark current phase `complete`, set `completed` timestamp, increment `current_phase`
2. Apply phase skipping based on mode if next phase is in skip list
3. Confirm to user: "Phase X complete. Next: Phase Y — [description]. Say 'next phase' to continue."
