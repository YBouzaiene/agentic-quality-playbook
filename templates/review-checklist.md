# Review checklist (human reviewer)

## Scope and intent
- [ ] Solves the ticket and only the ticket
- [ ] No unexplained refactors, renames or new abstractions
- [ ] Non-goals respected

## Evidence
- [ ] Each acceptance criterion maps to a test
- [ ] New tests fail without the change
- [ ] Edge cases and error paths covered
- [ ] UI changes have screenshots

## Design
- [ ] Fits the existing architecture; no rule disabled
- [ ] Naming and structure understandable at first read
- [ ] No duplication of existing functionality
- [ ] Dependencies justified

## Quality facets
- [ ] Security: input validation, authz, secrets, injection
- [ ] Performance: loops over large data, N+1 queries, memory
- [ ] Reliability: failure handling, timeouts, idempotency
- [ ] Compatibility and migrations

## Process
- [ ] Branch and commits carry the issue number
- [ ] Docs updated
- [ ] Findings addressed or ticketed
- [ ] A recurring comment? Add it to the harness
