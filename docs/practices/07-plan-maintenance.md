# 07 · Plan Maintenance

**Targets:** *Maintainable?*

## Why
- Avoid decay of code and architecture (and the future cost it carries).
- Keep the cost of evolving the system low, **also for agents**: a tidy code base is cheaper to prompt against.
- Agents make maintenance work itself cheaper; there is less reason to postpone it.

## How
1. **Create maintenance tickets as you go.** When you notice something, file it with context.
2. **Reserve a fixed share of capacity**, for example 20%, and treat it as non-negotiable.
3. **Pull from the maintenance backlog** into every sprint.
4. **Replace `TODO` / `FIXME` markers with tickets.** Markers are invisible to planning; tickets are not.
5. **Watch the ratio.** Plot effort by category over time; if maintenance share falls to a sliver, expect the bug share to rise later.

## What counts as maintenance
- Refactoring and structure repair
- Dependency and platform upgrades
- Test improvements and flaky-test removal
- Removing dead code and duplication
- Documentation and ADR upkeep
- Harness upkeep: `AGENTS.md`, skills, rules
- Performance and security hardening not tied to a feature

## Maintenance ticket quality
Use the [maintenance template](../../templates/tickets/maintenance.md): **problem**, **expected outcome**, hints, non-goals. "Clean up X" is not a ticket.

## Using agents for maintenance
Good fit: mechanical migrations, test generation for gaps, duplication removal, renames. Keep the same gates: tests first, small change sets, human review.

## Anti-patterns
- "We'll do a refactoring sprint someday"
- Maintenance only when nothing else is urgent (it is never nothing)
- Hidden maintenance bundled into feature diffs
