# 03 · Ownership and Responsibility

**Targets:** *Trustworthy?* · *Explainable?*

## Why a human must own it
Coding agents:
- make mistakes, including *rookie* ones and bad architectural turns
- do not always find the best solution
- write code that clashes with your mental model
- build on top of their own earlier output
- can age your code base faster than you notice

> Responsibility for product quality is a central part of the job. You are paid to deliver solutions that make customers happy and keep them.

Not reading code, even through agentic inquiry, is acceptable only when you are prototyping, building throwaway software, have no users, knowingly take on debt and risk, or face basic problems. State it explicitly when you do it.

## The review pipeline

```
agent work ──► self-review & simplify ──► second agent reviewer ──► human review ──► merge
                 (author)                  (different tool)          (owner)
                         ▲                                              │
                         └────────── findings refine the harness ◄──────┘
```

### Step 1: Review the agent's *best* work
- Run a **simplification** pass (code-quality focus) and a **code-review** pass before you look.
- Use an **additional, different** review tool if you have one; diversity finds different bugs.
- Hand the human reviewer your best effort, not a first draft.

### Step 2: Still do manual review
Reasons:
1. Shares knowledge across the team
2. Finds bugs before they ship
3. Reveals what the harness lacks
4. Catches the fraction of agent output (order of 10 to 20%) that is simply bad

A reviewer may step into the developer role: fix findings, commit, hand back.

### Step 3: Understand and explain
- Ask the agent: *"How would you explain this change to someone seeing it for the first time?"*
- Request different **visualizations** of the change set: dependency graph before/after, call graph of touched code, sequence diagram.
- If you cannot explain it, do not merge it.

### Step 4: Require correctness evidence
- [ ] Every acceptance criterion is covered by at least one test
- [ ] Tests are at the appropriate level (unit / integration / end-to-end)
- [ ] **Tests fail when the change is removed**
- [ ] Bugs: a failing test reproduces the bug before the fix
- [ ] UI: screenshots attached
- [ ] Test-driven by default

### Step 5: Refine the harness
Each recurring review finding becomes an `AGENTS.md` line, a skill update or an automated rule. Build review-support tools if they do not exist.

## Reviewing change sets that are too large
Agents produce large diffs. Counter-measures:
- Ask for **smaller increments** and separate refactoring commits from behavior changes
- Review tests first; they state intent
- Review by architecture diff, then by risk hot-spots, then by line
- Reject unexplained scope creep (*"changes beyond the scope of the task"*)

## Reviewer's prompt checklist
- Does this solve the ticket, and only the ticket?
- Which implicit needs might it violate?
- What would break if this were wrong, and which test shows it is not?
- Would I understand this in six months?
- Did the agent add code, dependencies or abstractions nobody asked for?
