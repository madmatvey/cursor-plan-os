---
name: plan-requirements
description: >-
  Phase 3 of PlanOS. Converts a challenged idea into atomic, testable
  requirements with unique IDs and acceptance criteria. Produces
  03-requirements.md. Use when the user says "phase 3", "requirements",
  "write requirements", or "continue plan" when phase 2 is complete.
---

# PlanOS — Phase 3: Requirements

Convert the challenged idea into atomic, testable requirements. Produce `03-requirements.md`.

## Input

Read:
- `plans/<name>/00-intake.md` — scope, mode, summary
- `plans/<name>/02-challenge.md` — failure modes, narrowest viable version, fragile assumptions

## Process

1. **Extract the narrowest viable version** from `02-challenge.md` as the requirement boundary — do not write requirements for features outside it unless explicitly in full scope
2. **For each requirement**, write:
   - Unique ID (R1, R2, R3...)
   - Statement in the form: "The system [verb] [subject] [condition]"
   - Acceptance criteria: specific, observable outcomes
   - Priority: Must / Should / Could (MoSCoW — no "Won't")
   - Related failure mode from phase 2 (if applicable)
3. **Address each failure mode** from `02-challenge.md` with at least one requirement or an explicit decision to accept the risk
4. **Write** `plans/<name>/03-requirements.md` using `template.md`

## Requirement Writing Rules

- One behavior per requirement. If "and" appears in the statement, split it.
- No implementation details in requirements. "The system stores tokens" not "The system stores tokens in Redis."
- Acceptance criteria must be verifiable by a human tester or automated test — not by reading the code.
- Requirements that address failure modes must state the failure mode they mitigate.

## Priority Definitions

| Priority | Meaning |
|----------|---------|
| **Must** | The plan fails without this. Ships in first version. |
| **Should** | High value, no blocking dependency, but not fatal if deferred. |
| **Could** | Nice to have. Include only if it falls naturally from a Must. |

Do not add Could requirements speculatively. Every requirement must trace to a goal in the intake or a failure mode in the challenge.

## Output

Write `plans/<name>/03-requirements.md` using the structure in [template.md](template.md).

Update `plans/<name>/STATUS.yaml`: mark phase 3 complete.

## Quality Check

- [ ] Every requirement uses the form "The system [verb] [subject] [condition]"
- [ ] No requirement contains "and" (each is atomic)
- [ ] Every acceptance criterion is observable without reading the code
- [ ] Every failure mode from phase 2 has a corresponding requirement or explicit risk acceptance
- [ ] No implementation details appear in requirement statements
- [ ] Every requirement has a priority and at least two acceptance criteria
