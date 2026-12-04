# 05 · Definition of Done

**Targets:** *Trustworthy?* · *Maintainable?* · *Compliant?*

> A list of criteria that must be met before a product increment is considered done, before a change may merge into a release or development line.

## Why
- One shared quality standard
- A basis for discussion and for communication
- Better effort estimates, since "done" includes tests and docs

## Choose a quality goal first

| Level | Goal | Effect over time |
|---|---|---|
| 1 | Do not care | Steady decay |
| 2 | **No new** quality problems | Stops the bleeding |
| **3** | **Everyone cleans up in the code they change** | Gradual improvement where it matters (recommended) |
| 4 | No quality problems | Rarely affordable on an existing system |

Level 3 works because change concentrates where the system is alive. Cleaning exactly there maximizes value per hour.

## The merge request is the gate
- Use the DoD as the **description template** of every merge/pull request.
- Automatic checks fill in what they can; humans confirm the rest.
- Short-lived branches make this practical.

## Example DoD (adapt it)

- [ ] Code follows our coding guidelines; no errors or warnings in the IDE
- [ ] The change is **verifiably tested** (no non-trivial test gaps)
- [ ] **No new analysis findings** in the changed code (old findings in touched code addressed as agreed with the reviewer)
- [ ] User-visible changes: product documentation updated
- [ ] Data-format changes: migration written and tested at least once
- [ ] Feature-specific review checklists considered
- [ ] Agent-specific: self-review and simplification passes run; second reviewer run where available
- [ ] Agent-specific: author can explain every change; scope matches the ticket

## Evolving the DoD
Start with known best practice. Revisit in each quality retrospective. Remove items nobody checks; add items for recurring escapes.

## Anti-patterns
- A DoD that is a wall of text nobody reads
- Ticking boxes without evidence
- Different DoD per person
- Quality gates that are advisory only and always overridden

## Template
[`.github/PULL_REQUEST_TEMPLATE.md`](../../.github/PULL_REQUEST_TEMPLATE.md)
