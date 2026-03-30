# Implementation: [Plan Name]

*Phase 4 — PlanOS*

---

## Implementation Order

[Brief description of the sequencing rationale — why this order.]

1. [Unit 1 name] — foundation
2. [Unit 2 name]
3. [Unit 3 name]

---

## Unit: [Unit Name]

**Requirements:** R[n], R[n]

**Files:**

| File | Action | Description |
|------|--------|-------------|
| `path/to/file.ext` | create | [What this file is] |
| `path/to/file.ext` | modify | [What changes] |

**Tasks:**

1. [Atomic task — specific function, method, or configuration change]
2. [Atomic task]
3. [Atomic task]

**Tests:**

| Test | Type | File |
|------|------|------|
| [Test description — what it verifies] | unit | `path/to/test.ext` |
| [Test description] | integration | `path/to/test.ext` |

**Verification:**
[How to confirm this unit is complete. E.g., "Run `npm test auth` — all tests pass. Call `POST /auth/reset` with valid email — receives 200 and email is sent."]

---

## Unit: [Unit Name]

**Requirements:** R[n]

**Files:**

| File | Action | Description |
|------|--------|-------------|
| `path/to/file.ext` | modify | [What changes] |

**Tasks:**

1. [Atomic task]
2. [Atomic task]

**Tests:**

| Test | Type | File |
|------|------|------|
| [Test description] | unit | `path/to/test.ext` |

**Verification:**
[How to confirm this unit is complete.]

---

*[Repeat for each unit in implementation order.]*

---

## Coverage Matrix

| Requirement | Unit(s) | Priority |
|-------------|---------|---------|
| R1 | [Unit name] | Must |
| R2 | [Unit name], [Unit name] | Must |
| R3 | [Unit name] | Should |

---

*Generated: [date] | Status: Draft*
