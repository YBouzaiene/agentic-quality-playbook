---
name: self-review
description: Review your own diff before handing it to a human. Use before opening or updating a merge request.
---

# Self-review

## Procedure
1. Show the diff against the target branch. Read it as a skeptical reviewer.
2. **Scope:** list changes not required by the ticket; revert or move them to a new ticket.
3. **Simplify:** remove dead code, speculative abstractions and duplication you introduced.
4. **Evidence:** map each acceptance criterion to a test. Confirm each new test fails without the change (revert the production change temporarily or use stash).
5. **Checks:** run the project's pre-commit check; fix all findings in touched code.
6. **Explain:** write the PR description: what, why, how verified, risks, what was *not* verified.
7. Report anything you are unsure about instead of hiding it.

## Output format
```
Scope: ok | issues (list)
Tests: criterion -> test mapping
Checks: pass | fail (list)
Risks / unverified:
```
