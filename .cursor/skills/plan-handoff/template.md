# Handoff: [Plan Name]

*Phase 7 — PlanOS*

---

## Executive Summary

[One paragraph: what is being built, why it matters, what the expected outcome is after implementation. Written for a technical stakeholder who has not read the prior phases.]

---

## Implementation Checklist

Implementation order is dependency-correct. Complete units in sequence.

- [ ] **[Unit 1 name]** — R[n], R[n]
  Files: `path/to/file.ext` (create), `path/to/file.ext` (modify)

- [ ] **[Unit 2 name]** — R[n]
  Files: `path/to/file.ext` (modify)

- [ ] **[Unit 3 name]** — R[n], R[n]
  Files: `path/to/file.ext` (create)

*[Continue for all units from Phase 4 in order.]*

---

## Unresolved Conditions

Validation findings from Phase 5 that require action before or during implementation.

| Finding | Required Change | Blocking? |
|---------|----------------|----------|
| [CEO/DES/ENG-n] | [Specific change] | Yes / No |

[If none: "No unresolved conditions. All validation findings resolved or accepted."]

---

## Accepted Risks

Failure modes from Phase 2 that are not mitigated by a requirement. The implementor accepts these.

| Risk | Condition | Acceptance Rationale |
|------|-----------|---------------------|
| [Failure mode name] | [When it occurs] | [Why it is accepted] |

[If none: "No accepted risks. All failure modes addressed by requirements."]

---

## Next Actions

The first three steps for the implementor, in order.

1. **[Action]**
   [Specific instruction — file to open, command to run, function to write. Enough detail to act without clarification.]

2. **[Action]**
   [Specific instruction.]

3. **[Action]**
   [Specific instruction.]

---

## Phase File References

| Phase | File | Contents |
|-------|------|---------|
| 0 — Intake | `plans/[name]/00-intake.md` | Mode, scope, prior work |
| 1 — Context | `plans/[name]/01-context.md` | Architecture map, constraints |
| 2 — Challenge | `plans/[name]/02-challenge.md` | Failure modes, fragile assumptions |
| 3 — Requirements | `plans/[name]/03-requirements.md` | R1–R[n] with acceptance criteria |
| 4 — Implementation | `plans/[name]/04-implementation.md` | Units, tasks, tests |
| 5 — Validation | `plans/[name]/05-validation.md` | Review verdicts and findings |
| 6 — Deep Dive | `plans/[name]/06-deep-dive.md` | Confidence gap analysis |

---

*Generated: [date] | Status: Final*
