# Stage-Routed Challenge Questions

Select the appropriate question bank based on mode from `00-intake.md`.

---

## Early-Stage Questions

Use when mode is: **Greenfield** or **Spike**

These questions test whether the idea is worth pursuing at all.

1. **Is demand real?**
   Is there demonstrated evidence that users have this problem today, or is this an assumed problem? What is the evidence?

2. **What replaces today's solution?**
   How are users solving this problem right now? Why is the current solution insufficient — what specific failure does it produce?

3. **What is the narrowest viable version?**
   Strip the idea to its core value. What is the minimum that a real user would pay for or rely on? What features are in the current scope but not in the narrowest version?

4. **Who is the first user?**
   Name a specific person or role who would use this immediately after launch. What does their workflow look like before and after?

5. **What breaks first?**
   If this ships and gets 10x the expected usage in week one, what fails? Is that failure catastrophic or recoverable?

6. **What assumption is load-bearing?**
   Identify the single assumption that, if wrong, makes the most other requirements invalid. State it explicitly.

7. **What is the exit condition for the spike?** *(Spike mode only)*
   What specific question does this spike answer? How will you know when the spike is done?

---

## Later-Stage Questions

Use when mode is: **Feature**, **Refactor**, or **Bugfix**

These questions test whether the implementation approach is sound for an existing system.

1. **What breaks at scale?**
   At what order-of-magnitude increase in users, data, or traffic does the proposed implementation fail? State the specific bottleneck.

2. **What do real users actually do?**
   Describe the actual usage pattern, not the happy path. What do users do that is not in the requirements? How does the implementation handle it?

3. **What assumption is most fragile?**
   Identify the assumption in the current design that has the least validation. What happens to the implementation if that assumption is wrong?

4. **What is the migration path?**
   For existing users: how do they transition from the current state to the new state? What data migrations are required? What can go wrong during migration?

5. **What is the rollback plan?**
   If this ships and is wrong, how do you revert? Can you revert without a data migration? State what is and is not reversible.

6. **Where does this interact with the existing system in unexpected ways?**
   Identify the integration points from `01-context.md`. For each: what happens if the contract changes? What are the implicit dependencies that are not in the interface?

7. **What is under-specified?**
   List the requirements or behaviors that the current description does not address but that the implementation will encounter. Each under-specification is a place where the implementor will make a decision without guidance.

8. **What existing behavior does this change?** *(Refactor or Bugfix mode)*
   Name the behaviors that currently work and could break. How will you verify they still work after the change?
