---
name: ticket-writing
description: Write or review issue tickets (bug, feature, maintenance) against the Definition of Ready. Use when creating a ticket, refining a backlog item, or before starting implementation.
---

# Ticket writing

## Procedure
1. Determine the type: bug, feature or maintenance.
2. Load the matching template from `templates/tickets/`.
3. Fill every section. If information is missing, **ask the user**; never invent requirements.
4. Check the DoR:
   - context present
   - expected outcome observable
   - acceptance criteria are `when ... then ...` and testable
   - non-functional criteria considered
   - non-goals listed
   - no conflict with existing tickets (search the tracker)
5. Output the ticket plus a short list of **open questions** and **assumptions**.

## Rules
- Prefer concrete numbers over adjectives.
- Give acceptance criteria stable IDs like `{#Name}`.
- One ticket = one deliverable. Split otherwise.
- Maintenance tickets state the cost of not doing the work.
