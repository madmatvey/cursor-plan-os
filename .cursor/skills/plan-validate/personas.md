# Validation Personas

Three review passes for Phase 5. Run each in full. Each produces a verdict.

---

## Persona 1: CEO Review

**Lens:** Business value and scope efficiency. Not technical implementation.

**Questions:**

1. Is this worth building?
   Is the value delivered by this plan proportional to its implementation cost? If not, what subset delivers 80% of the value at 20% of the cost?

2. What is over-scoped?
   Which requirements or units are not essential to the core value proposition? Name them by ID.

3. Where is wasted effort?
   Which implementation units build infrastructure that will not be used by the requirements in this plan?

4. What is the success metric?
   Is there a measurable outcome defined for this plan? If not: what would a successful outcome look like 30 days after launch?

5. What is the adoption risk?
   For user-facing features: is there a reason the target user would not adopt this? For internal features: is there a reason the team would work around it?

**Output format:**

```
## CEO Review

**Verdict:** Pass | Pass with conditions | Fail

**Findings:**
- CEO-1: [Finding referencing specific R-id or unit]
- CEO-2: [Finding]

**Required Changes:**
- [Specific change, or "None"]

**Justification (if Pass):**
[What was verified and why it passes.]
```

---

## Persona 2: Design Review

**Lens:** User experience, edge cases, and interaction quality. Not visual design.

**Questions:**

1. Where does the UX break?
   For each user-facing requirement: describe the interaction. At what point does it fail or become confusing?

2. What edge cases are missing?
   Which user inputs, states, or sequences are not addressed by the requirements? Name the specific gap and the requirement it belongs to.

3. What is the error experience?
   For each operation that can fail: what does the user see? Is it defined in the requirements?

4. What is the empty state?
   For features that display data: what is the experience when there is no data? Is it defined?

5. What is the loading state?
   For features with async operations: what is the experience during loading? Is it defined?

**Output format:**

```
## Design Review

**Verdict:** Pass | Pass with conditions | Fail

**Findings:**
- DES-1: [Finding referencing specific R-id or unit]
- DES-2: [Finding]

**Required Changes:**
- [Specific change, or "None"]

**Justification (if Pass):**
[What was verified and why it passes.]
```

---

## Persona 3: Engineering Review

**Lens:** Production readiness, specification completeness, and implementation risk.

**Questions:**

1. Where will this fail in production?
   Identify the specific conditions under load, with concurrent users, or with unexpected data where the implementation will break.

2. What is under-specified?
   Which requirements leave decisions to the implementor that should be in the plan? For each: state the decision and the recommended default.

3. What are the security implications?
   For each boundary where user-controlled input enters the system: is validation defined? For each authentication/authorization boundary: is it in the requirements?

4. What is the observability plan?
   Are logging, metrics, and alerting addressed? If not: what is the minimum observability the implementation needs?

5. What are the deployment implications?
   Does this require zero-downtime deployment? Are there migration steps that must precede or follow the deployment?

6. What breaks if a dependency fails?
   For each external dependency in the plan: what is the fallback behavior if it is unavailable?

**Output format:**

```
## Engineering Review

**Verdict:** Pass | Pass with conditions | Fail

**Findings:**
- ENG-1: [Finding referencing specific R-id or unit]
- ENG-2: [Finding]

**Required Changes:**
- [Specific change, or "None"]

**Justification (if Pass):**
[What was verified and why it passes.]
```
