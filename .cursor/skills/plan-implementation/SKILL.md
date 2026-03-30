---
name: plan-implementation
description: >-
  Phase 4 of PlanOS. Breaks requirements into implementation units with exact
  file paths, tasks, tests, and verification steps. Produces 04-implementation.md.
  Use when the user says "phase 4", "implementation", "break this into tasks",
  or "continue plan" when phase 3 is complete.
---

# PlanOS — Phase 4: Implementation

Break requirements into implementation units. Produce `04-implementation.md`.

## Input

Read:
- `plans/<name>/00-intake.md` — scope, affected files
- `plans/<name>/01-context.md` — system map, entry points, existing patterns
- `plans/<name>/03-requirements.md` — all requirements with IDs

## Process

1. **Group requirements** into logical implementation units (a unit is a coherent chunk of work, usually 1-3 requirements)
2. **For each unit**:
   - Name it (noun phrase describing the capability delivered)
   - List the exact files affected, with action (create / modify / delete)
   - Map to requirement IDs it implements
   - List implementation tasks in execution order
   - List tests required (unit, integration, or E2E)
   - Define the verification step (how to confirm it's done)
3. **Order units** by implementation dependency — a unit that another unit depends on comes first
4. **Identify shared infrastructure** needed across units (migrations, shared types, base classes) — list these as a "Foundation" unit that runs first
5. **Write** `plans/<name>/04-implementation.md` using `template.md`

## File Path Rules

- Use actual paths from the codebase where files exist — search if needed
- For new files: state the intended path following the codebase's existing conventions
- Do not use placeholder paths like `src/feature/something.ts` — use real paths

## Task Writing Rules

- Tasks are in execution order
- Each task is a single, completable action (not "implement auth" — "add `validateToken(token: string)` to `src/auth/tokens.ts`")
- Tasks that depend on each other are in order; parallel tasks are grouped
- No task should take more than half a day — if it does, break it

## Test Writing Rules

For each unit, list tests that would fail before implementation and pass after:
- Unit tests: function-level, mocked dependencies
- Integration tests: across boundaries, real dependencies
- E2E tests: full user-facing flows (only when the unit is user-facing)

State test file paths using the codebase's existing test conventions.

## Output

Write `plans/<name>/04-implementation.md` using the structure in [template.md](template.md).

Update `plans/<name>/STATUS.yaml`: mark phase 4 complete.

## Quality Check

- [ ] Every Must requirement from R-file is covered by at least one unit
- [ ] Every file path is real or follows the codebase's naming convention exactly
- [ ] Foundation unit (if needed) is listed first
- [ ] No unit has a task that says "implement [unit name]" — all tasks are atomic
- [ ] Every unit has at least one test
- [ ] Implementation order is dependency-correct (no unit requires output from a later unit)
