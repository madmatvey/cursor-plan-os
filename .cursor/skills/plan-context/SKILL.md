---
name: plan-context
description: >-
  Phase 1 of PlanOS. Maps codebase architecture relevant to the plan, captures
  constraints, and lists external dependencies. Produces 01-context.md. Use when
  the user says "phase 1", "context", "map the architecture", or "continue plan"
  when phase 0 is complete.
---

# PlanOS — Phase 1: Context

Map the architecture. Identify constraints. List external dependencies. Produce `01-context.md`.

## Input

Read `plans/<name>/00-intake.md` — specifically the Scope and Mode sections.

## Process

1. **Explore the codebase** using the affected files and modules listed in intake scope
2. **Build the system map**: trace data flow and control flow through the relevant subsystem
3. **Identify entry points**: where does execution begin for this feature area?
4. **Identify integration points**: what does this subsystem call, and what calls it?
5. **Surface constraints**: tech debt, architectural decisions, version pins, performance floors that affect the plan
6. **List external dependencies**: services, APIs, SDKs with their current versions if detectable
7. **Write** `plans/<name>/01-context.md` using `template.md`

## Exploration Approach

Use semantic search and grep to build the context map. Do not read every file — trace the relevant path:

1. Start from entry points listed in intake scope
2. Follow calls one level deep
3. Note shared models, utilities, and constants that cross boundaries
4. Identify any configuration files that affect the affected area

Focus on: what is already there that the plan must work with or around.

## System Map Format

The system map in the output is a component diagram showing:
- Components involved in the feature area (boxes)
- Data flow between them (arrows with direction)
- External systems as distinct nodes

Use prose if the diagram would be misleading — some architectures don't diagram well.

## Output

Write `plans/<name>/01-context.md` using the structure in [template.md](template.md).

Update `plans/<name>/STATUS.yaml`: mark phase 1 complete.

## Quality Check

- [ ] System map covers all components named in the intake scope
- [ ] Entry points are identified with actual file paths
- [ ] Integration points name the actual APIs/contracts, not categories
- [ ] Constraints are specific (e.g., "PostgreSQL 14, no JSON columns in hot paths") not vague ("database constraints")
- [ ] External dependencies include version numbers where detectable
- [ ] No component is listed without its responsibility stated
