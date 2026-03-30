# Context: [Plan Name]

*Phase 1 — PlanOS*

---

## System Map

[Component diagram or prose description of the architecture relevant to this plan.]

```
[ComponentA] ──(data)──> [ComponentB] ──(event)──> [ComponentC]
      |                        |
      └──────────────> [SharedModel]
```

**Component Responsibilities:**

| Component | Responsibility | Location |
|-----------|---------------|----------|
| [Name] | [What it does] | `path/to/component` |
| [Name] | [What it does] | `path/to/component` |

## Entry Points

[Where execution starts for this feature area.]

- `[path/to/entry.ext]` — [description of what enters here]
- `[path/to/entry.ext]` — [description]

## Integration Points

[What this subsystem calls, and what calls it.]

**Inbound (calls into this area):**
- `[caller]` calls `[callee]` via `[interface/contract]`

**Outbound (this area calls):**
- `[component]` calls `[service/module]` via `[interface/contract]`

## Known Constraints

[Technical, architectural, or operational constraints the plan must work within.]

- **[Constraint name]**: [Specific constraint, e.g., "Auth tokens expire after 15 min — no sliding sessions"]
- **[Constraint name]**: [Specific constraint]

## External Dependencies

| Dependency | Version | Purpose | Notes |
|------------|---------|---------|-------|
| [name] | [version] | [why used] | [gotchas] |

## Existing Patterns

[Conventions, abstractions, or patterns already in place that the plan should follow.]

- [Pattern name]: [description and where to find an example]

## Technical Debt

[Known debt in the affected area that the plan will encounter or must not worsen.]

- [Debt item]: [impact on this plan]
- [or "None identified"]

---

*Generated: [date] | Status: Draft*
