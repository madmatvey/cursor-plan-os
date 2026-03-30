---
name: plan-deepen
description: >-
  Phase 6 of PlanOS. Scores all plan sections using confidence gap analysis,
  identifies the weakest section, and performs a targeted deep analysis on it.
  Designed to be run iteratively. Produces 06-deep-dive.md. Use when the user
  says "phase 6", "deep dive", "deepen the plan", "confidence gap", or
  "continue plan" when phase 5 is complete.
---

# PlanOS — Phase 6: Deep Dive

Score every section. Target the weakest. Produce `06-deep-dive.md`.

This phase is designed to be run iteratively: after the deep dive improves the weakest section, re-score to find the next weakest. Stop when all scores are below the threshold.

## Input

Read all prior phase files:
- `plans/<name>/00-intake.md` through `plans/<name>/05-validation.md`
- Any prior `plans/<name>/06-deep-dive.md` (if this is an iteration)

## Scoring

Score each section using the Confidence Gap formula:

```
Score = Issues Found + Risk + Criticality
```

| Factor | Definition | Scale |
|--------|-----------|-------|
| **Issues Found** | Number of open questions, gaps, or contradictions in this section | 0–4 |
| **Risk** | How badly the plan fails if this section is wrong | 0–4 |
| **Criticality** | How many other sections depend on this section being correct | 0–4 |

Maximum score: 12. Scores above 6 require immediate attention.

## Sections to Score

Score each of these sections across all phase files:

1. Scope definition (from intake)
2. Architecture / system map (from context)
3. Failure mode analysis (from challenge)
4. Requirement completeness (from requirements)
5. Implementation unit coverage (from implementation)
6. Validation findings resolution (from validation)

## Process

1. **Score all sections** — produce the score table
2. **Identify the highest-scoring section** — this is the deep dive target
3. **State the specific gaps** driving the score (what is missing or wrong)
4. **Perform the deep analysis** on that section only — not the full plan
5. **Produce the improvement** — concrete additions or changes to the targeted section
6. **State the new score** after improvement
7. **If this is an iteration**: show the score delta from prior run
8. **Write** `plans/<name>/06-deep-dive.md` using `template.md`

## Stopping Condition

Stop iterating when all section scores are 5 or below. A plan with all scores at or below 5 is ready for handoff.

If a section cannot be improved below 6 (e.g., a genuine unknown), flag it explicitly in the output and proceed — do not loop indefinitely.

## Output

Write `plans/<name>/06-deep-dive.md` using the structure in [template.md](template.md).

On subsequent iterations, append a new iteration block to the existing file rather than overwriting it.

Update `plans/<name>/STATUS.yaml`: mark phase 6 complete.

## Quality Check

- [ ] All six sections are scored
- [ ] Score formula is applied consistently (not subjective labels)
- [ ] Deep dive targets the highest-scoring section, not the most convenient one
- [ ] Improvement section produces concrete additions, not recommendations
- [ ] New score after improvement is stated
- [ ] Stopping condition is evaluated
