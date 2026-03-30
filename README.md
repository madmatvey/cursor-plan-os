# Cursor PlanOS

A planning operating system for Cursor. Turns ideas into structured, production-ready implementation plans through a 7-phase document-driven workflow.

## What It Is

Planning in chat produces plans that live in chat history — unversioned, unreferenceable, lost after context resets. PlanOS produces plans as files: versioned, diffable, inspectable, and readable by the next phase's skill.

Each phase is a Cursor skill that reads the previous phase's output and writes the next artifact. Every artifact is a markdown file in `plans/<plan-name>/`. The full plan for a feature is a directory of 8 files, checkpointable at any phase.

## Installation

### Option A — Install into an existing project

Run this one-liner from inside your project directory:

```bash
git clone https://github.com/madmatvey/cursor-plan-os /tmp/plan-os && bash /tmp/plan-os/install.sh
```

This copies all PlanOS skills and rules into your project's `.cursor/` folder and creates the `plans/` directory. Reload Cursor after running.

### Option B — Use PlanOS as a standalone repo

Clone the repo and open it directly in Cursor. All skills and rules are already active:

```bash
git clone https://github.com/madmatvey/cursor-plan-os
```

### Option C — Install for your user via Cursor Chat commands

Use this when you want PlanOS available as user-level skills across projects.

In Cursor Chat, run:

```text
/create-skill  Help me create this skill set for Cursor for my user from @https://github.com/madmatvey/cursor-plan-os
```

Then add the rule from this repo into Cursor **User Settings** (AI rules):

```text
Add the rule from @https://github.com/madmatvey/cursor-plan-os.git to my Cursor User Settings rules.
```

## Updating

### If you used Option A (installed into a project)

From inside the cloned `cursor-plan-os` repo, pull the latest and re-run the installer with `--update`:

```bash
cd /path/to/cursor-plan-os
git pull
bash install.sh --update /path/to/your-project
```

Or, from inside your project with the repo on disk:

```bash
bash /path/to/cursor-plan-os/install.sh --update
```

`--update` overwrites existing PlanOS files. Your `plans/` directory and any custom changes to `personas.md`, `stage-questions.md`, or templates are not touched — only the skill logic and rules are updated.

### If you used Option B (standalone repo)

```bash
git pull
```

Reload Cursor after pulling.

### If you used Option C (user-level skills and rules)

Re-run the same two Cursor Chat commands so your user skills and user rules match the latest repository version.

## Quick Start

1. Open Cursor in a project
2. Start a new chat (Agent mode)
3. Say: `start a new plan for <your idea>`
4. The `plan-os` skill routes you to Phase 0 (Intake)
5. Continue saying `next phase` to progress through the workflow

Plans are saved to `plans/<plan-name>/`. Each phase produces one file.

## The 7-Phase Workflow

| Phase | File | What It Does |
|-------|------|--------------|
| 0 — Intake | `00-intake.md` | Classifies the work, determines scope and mode |
| 1 — Context | `01-context.md` | Maps the codebase architecture relevant to the plan |
| 2 — Challenge | `02-challenge.md` | Critically evaluates the idea, names failure modes |
| 3 — Requirements | `03-requirements.md` | Produces atomic testable requirements (R1, R2...) |
| 4 — Implementation | `04-implementation.md` | Breaks requirements into units with real file paths |
| 5 — Validation | `05-validation.md` | CEO / Design / Engineering review passes |
| 6 — Deep Dive | `06-deep-dive.md` | Confidence gap scoring, targeted improvement |
| 7 — Handoff | `07-handoff.md` | Summary, implementation order, next actions |

## Lightweight Paths

Not every idea needs 8 phases. The orchestrator applies phase skipping based on intake classification:

| Mode | Skipped Phases |
|------|---------------|
| Bugfix | 1 (Context), 5 (Validation), 6 (Deep Dive) |
| Spike | 5 (Validation), 6 (Deep Dive) |
| Feature / Refactor | None |
| Greenfield | None |

## Plans Directory

All planning artifacts live in `plans/`. Structure:

```
plans/
  auth-password-reset/
    STATUS.yaml           # Phase completion state (auto-managed)
    00-intake.md
    01-context.md
    02-challenge.md
    03-requirements.md
    04-implementation.md
    05-validation.md
    06-deep-dive.md
    07-handoff.md
```

Each plan directory is independent. You can have multiple plans in progress simultaneously.

## Customization

- **Personas** (`plan-validate/personas.md`): Add or replace CEO/Design/Engineering with your team's review roles
- **Stage questions** (`plan-challenge/stage-questions.md`): Add domain-specific questions for early or later-stage evaluation
- **Templates**: Edit any `template.md` to match your team's document conventions
- **Anti-sycophancy rule** (`.cursor/rules/anti-sycophancy.mdc`): Adjust the constraints if needed — but note that hedging in plans is the primary source of implementation failure

## Key Principles

**Planning is not a conversation.** A plan that lives only in chat history is not a plan — it's a transcript. PlanOS plans are files.

**Challenge before requirements.** Phase 2 (Challenge) runs before Phase 3 (Requirements). Requirements derived from an unchallenged idea embed the idea's flaws. Challenge first, then formalize.

**Confidence gap scoring.** Phase 6 scores all sections by `Issues + Risk + Criticality` and targets only the weakest section. This prevents over-refining strong areas while weak ones stay broken.

**Anti-sycophancy by default.** The `.cursor/rules/anti-sycophancy.mdc` rule applies to every session in this repo. The agent takes positions, names failure modes, and does not hedge.
