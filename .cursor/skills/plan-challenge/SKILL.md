---
name: plan-challenge
description: >-
  Phase 2 of PlanOS. Critically evaluates the idea with anti-sycophancy
  constraints. Names failure modes, takes explicit positions, and produces
  falsifiable claims. Produces 02-challenge.md. Use when the user says
  "phase 2", "challenge", "evaluate this", "what are the risks", or
  "continue plan" when phase 1 is complete.
---

# PlanOS — Phase 2: Challenge

Evaluate the idea critically. Take positions. Name failure modes. Produce `02-challenge.md`.

This is the most important phase. Requirements derived from an unchallenged idea embed the idea's flaws.

## Input

Read:
- `plans/<name>/00-intake.md` — mode, summary, scope
- `plans/<name>/01-context.md` — constraints, existing patterns, technical debt
- Read [stage-questions.md](stage-questions.md) to select the appropriate question bank

## Question Bank Selection

Determine the stage from the mode in `00-intake.md`:

- **Early-stage questions**: use when mode is Greenfield or Spike
- **Later-stage questions**: use when mode is Feature, Refactor, or Bugfix

Apply all questions from the selected bank. Do not skip questions because the answer is "not applicable" — state why it does not apply.

## Process

1. **Read stage-questions.md** and select the correct bank
2. **For each question**, produce:
   - A direct answer (no hedging)
   - The evidence behind the answer
   - What evidence would change the position
3. **Identify the three highest-risk failure modes** — not generic categories, specific failure paths with conditions
4. **State what the narrowest viable version is** — what is the minimum that delivers real value
5. **Identify the most fragile assumption** — the one assumption that, if wrong, invalidates the most requirements
6. **Write** `plans/<name>/02-challenge.md` using `template.md`

## Anti-Sycophancy Rules (Mandatory)

- State a position on every question. "It depends" is not a position.
- Every claim must be falsifiable: "This will fail when X because Y."
- Do not list pros and cons as equally weighted. Rank them.
- Do not soften failure modes. If the architecture breaks at 10k users, say so.

## Output

Write `plans/<name>/02-challenge.md` using the structure in [template.md](template.md).

Update `plans/<name>/STATUS.yaml`: mark phase 2 complete.

## Quality Check

- [ ] Every stage question is answered with a direct position
- [ ] Each answer includes what evidence would change the position
- [ ] Three failure modes are named with specific conditions (not categories)
- [ ] Narrowest viable version is stated
- [ ] Most fragile assumption is identified
- [ ] No hedging language appears in the document
