---
name: plan-validate
description: >-
  Phase 5 of PlanOS. Runs three sequential review passes using distinct personas
  (CEO, Design, Engineering) to surface gaps in value, UX, and production
  readiness. Produces 05-validation.md. Use when the user says "phase 5",
  "validate", "review the plan", or "continue plan" when phase 4 is complete.
---

# PlanOS — Phase 5: Validation

Run three review passes. Each persona produces verdicts, not opinions. Produce `05-validation.md`.

## Input

Read all prior phase files:
- `plans/<name>/00-intake.md`
- `plans/<name>/02-challenge.md`
- `plans/<name>/03-requirements.md`
- `plans/<name>/04-implementation.md`

Read [personas.md](personas.md) for the three persona definitions and their specific questions.

## Process

Run each persona pass in sequence. Each pass:
1. Reads the full plan through that persona's lens
2. Answers the persona's questions from `personas.md`
3. Produces a verdict (Pass / Pass with conditions / Fail)
4. Lists specific findings with IDs (CEO-1, DES-1, ENG-1...)
5. States required changes (for Fail or Pass with conditions) or None (for Pass)

**All three passes must complete.** Do not skip a persona because the plan appears strong. A plan that passes all three is a plan that has been stress-tested.

## Verdict Definitions

| Verdict | Meaning |
|---------|---------|
| **Pass** | No blocking issues. Plan can proceed to Phase 6. |
| **Pass with conditions** | Issues found that must be addressed before implementation begins, but do not require replanning. |
| **Fail** | Issues found that require returning to a prior phase. State which phase and why. |

## Anti-Sycophancy Rules for Validation

- Every finding must name a specific requirement, unit, or section — not "the authentication area."
- A verdict of Pass must be justified — state what was checked and why it passes.
- Required changes must be specific actions, not suggestions.

## Output

Write `plans/<name>/05-validation.md` using the structure in [template.md](template.md).

If any persona returns Fail, state which phase to return to and why. Do not proceed to Phase 6 with an unresolved Fail verdict.

Update `plans/<name>/STATUS.yaml`: mark phase 5 complete.

## Quality Check

- [ ] All three persona passes are complete
- [ ] Every finding references a specific requirement ID, unit name, or section name
- [ ] Every Pass verdict includes justification, not just the label
- [ ] Required changes are specific and actionable
- [ ] Fail verdicts name the phase to return to and the specific issue
