---
name: plan-intake
description: >-
  Phase 0 of PlanOS. Classifies the work type, determines scope, and flags prior
  context. Produces 00-intake.md. Use when starting a new plan or when the user
  says "intake", "classify this", "phase 0", or "start plan".
---

# PlanOS — Phase 0: Intake

Classify the work. Determine scope. Surface prior context. Produce `00-intake.md`.

## Input

- User's idea description (from message or selected text)
- Existing codebase (for scope detection)

## Process

1. **Classify mode** using the decision table below
2. **Determine scope**: which modules, files, or systems are affected
3. **Check for prior work**: search codebase for related implementations, prior attempts, existing patterns
4. **Identify external dependencies**: third-party services, APIs, libraries required
5. **Flag short-circuit path**: if mode is Bugfix or Spike, note which phases will be skipped
6. **Write** `plans/<name>/00-intake.md` using `template.md`

## Mode Classification

| Mode | Criteria |
|------|----------|
| **Feature** | New capability added to an existing codebase |
| **Greenfield** | New project or subsystem with no prior codebase |
| **Bugfix** | Fixing a known defect; scope is limited and defined |
| **Refactor** | Restructuring existing code without changing behavior |
| **Spike** | Time-boxed investigation or prototype; output is learning, not production code |

When the mode is ambiguous, classify by the primary output: if it ships to users, it's Feature; if it restructures internals, it's Refactor.

## Scope Detection

Search the codebase for:
- Files and modules directly implementing the described functionality
- Entry points (routes, controllers, event handlers) that would be modified
- Shared utilities and models that would be touched
- Database migrations or schema changes required
- Test files that would need updating

List affected areas with actual file paths where identifiable.

## Output

Write `plans/<name>/00-intake.md` using the structure in [template.md](template.md).

Update `plans/<name>/STATUS.yaml`: mark phase 0 complete, set mode field.

## Quality Check

- [ ] Mode is one of the five defined options
- [ ] Scope lists specific files/modules, not vague areas
- [ ] Prior work section is populated (even if the answer is "none found")
- [ ] External dependencies are named, not described generically
- [ ] Lightweight path is flagged if mode is Bugfix or Spike
