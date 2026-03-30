---
name: plan-handoff
description: >-
  Phase 7 of PlanOS. Produces the final handoff document: executive summary,
  ordered implementation checklist, open risks, and next actions. The terminal
  artifact that an engineer picks up and executes. Produces 07-handoff.md. Use
  when the user says "phase 7", "handoff", "finalize the plan", or "continue
  plan" when phase 6 is complete.
---

# PlanOS — Phase 7: Handoff

Synthesize all phases into a single actionable handoff. Produce `07-handoff.md`.

This document is what an engineer picks up on day one. It must be self-contained enough to act on without reading every phase file, but it references them for depth.

## Input

Read all prior phase files:
- `plans/<name>/00-intake.md` through `plans/<name>/06-deep-dive.md`

## Process

1. **Write the executive summary**: one paragraph covering what is being built, why, and the expected outcome
2. **Compile the implementation checklist**: ordered list of all implementation units from phase 4, with their requirement IDs and file paths
3. **List unresolved conditions**: validation findings from phase 5 that are "Pass with conditions" and not yet addressed
4. **List accepted risks**: failure modes from phase 2 that are not mitigated by requirements
5. **Write next actions**: the first three things the implementor does, in order, with specific instructions
6. **List phase file references**: link to each phase file for depth on any section
7. **Write** `plans/<name>/07-handoff.md` using `template.md`

## Handoff Quality Standard

The handoff is the plan's final output. It is done when:
- An engineer unfamiliar with the planning process can read it and start implementing in under 10 minutes
- Every "next action" is specific enough to execute without further clarification
- Every accepted risk is named — the implementor knows what they are taking on

## Output

Write `plans/<name>/07-handoff.md` using the structure in [template.md](template.md).

Update `plans/<name>/STATUS.yaml`: mark phase 7 complete, set all phases to complete.

## Quality Check

- [ ] Executive summary is one paragraph — not a bullet list
- [ ] Implementation checklist is in dependency order (matches phase 4 ordering)
- [ ] Every unit in the checklist has a checkbox, requirement IDs, and file list
- [ ] Unresolved conditions from validation are listed (or explicitly "None")
- [ ] Accepted risks are named with their failure condition
- [ ] Next actions are specific: file paths, function names, exact commands where relevant
- [ ] Phase file references are complete
