# Agentic Quality Playbook

> A practical, opinionated field guide for keeping software quality high when AI coding agents write a large share of your code.

Agents make you faster. They do **not** make you responsible any less. This playbook distills a set of practices that keep a codebase healthy over months and years, not just over a single prompt.

- **Audience:** engineers, tech leads and teams adopting agentic coding (Claude Code, Codex, Cursor, Copilot agents, etc.).
- **Scope:** process, harness design, review, definition of ready/done, maintenance. Tool-agnostic.
- **Status:** living document. Pull requests welcome (see [CONTRIBUTING.md](CONTRIBUTING.md)).

---


> 📄 **practical Presentation & Summary:** [agentic_quality_playbook.pdf
](agentic_quality_playbook.pdf
)   **      :Important for every software Developer !!!!!!!**






## Table of contents

1. [The core idea in 60 seconds](#1-the-core-idea-in-60-seconds)
2. [Why quality needs active work](#2-why-quality-needs-active-work)
3. [Where agentic engineering hurts](#3-where-agentic-engineering-hurts)
4. [The Looping Eight practices](#4-the-looping-eight-practices)
5. [Getting started in one afternoon](#5-getting-started-in-one-afternoon)
6. [Working safely with agents](#6-working-safely-with-agents)
7. [Repository map](#7-repository-map)
8. [Quick checklists](#8-quick-checklists)
9. [Sources and further reading](#9-sources-and-further-reading)

---

## 1. The core idea in 60 seconds

1. **Quality is "the capability to satisfy stated or implied needs"** (ISO/IEC 25000). It has nine facets, not one.
2. **Quality decays by default.** Software that is not adapted loses value; software that is adapted carelessly loses structure. Only continuous, active effort holds the line.
3. **Agents amplify both directions.** They write code quickly, but they are weak at managing the side effects of their own changes over many iterations.
4. **Understanding is the real product of programming** (Peter Naur's *theory building*). Code you cannot explain is a liability, no matter who typed it.
5. **Therefore:** feed agents good tickets, give them a harness full of fast feedback, make a human own the result, keep changes small and traceable, gate merges on a shared definition of done, and spend a fixed share of capacity on maintenance.

> Use the time agents free up for **better work and higher quality**, not just for more output.

---

## 2. Why quality needs active work

### 2.1 Quality has nine facets

| Facet | Question it answers |
|---|---|
| Functional suitability | Does it do what users actually need? |
| Interaction capability (usability) | Can people use it effectively? |
| Performance efficiency | Is it fast and frugal enough? |
| Compatibility | Does it coexist and interoperate? |
| Reliability | Does it keep working, and recover when it does not? |
| Security | Is it protected against misuse? |
| Safety | Can it avoid harming people or the environment? |
| Flexibility (portability) | Can it be moved, configured, adapted? |
| **Maintainability** | Can we keep changing it cheaply? |

Maintainability is special: it silently supports all the others. When it rots, every other facet gets more expensive to protect.

### 2.2 Software ages (Parnas)

- **Lack of movement:** software must keep adapting to a changing world or it stops delivering value.
- **Ignorant surgery:** adapting software can itself cause decay when changes do not respect the existing structure.

Agents increase the number of changes per week, so they increase exposure to *ignorant surgery*. Research on continuous agentic settings reports that agent performance falls sharply, from above 80% on isolated tasks to roughly 38% when changes must build on earlier changes, because agents struggle with the side effects of their own work (see [sources](#9-sources-and-further-reading)).

### 2.3 Programming is theory building (Naur)

- Developers build a **theory of the problem** and a **theory of the solution**.
- Solution quality is how well those two theories match.
- Quality of an *increment* is the match between theories built by different programmers, humans or agents.
- Therefore: share theories (tickets, ADRs, docs, explanations), reuse them, and **verify them from time to time**.

---

## 3. Where agentic engineering hurts

| # | Question | Typical failure |
|---|---|---|
| 1 | **Needs addressed?** | Some needs missed; changes outside the task's scope |
| 2 | **Trustworthy?** | Code *sounds* correct; later increments expose problems. Confidence is not evidence |
| 3 | **Explainable?** | Huge change sets, poor naming; human review becomes the bottleneck |
| 4 | **Maintainable?** | Slow degeneration of the code base; evolving it gets costlier |
| 5 | **Compliant?** | No evidence of quality or security for audits and regulation (for example the EU Cyber Resilience Act) |

Each practice below targets one or more of these rows.

---

## 4. The Looping Eight practices

They form a loop, not a ladder: output from practice 6 feeds practice 7, which feeds the next round of practice 1.

| # | Practice | One-line purpose | Deep dive |
|---|---|---|---|
| 1 | **Definition of Ready** | Only start work that is actionable | [docs/practices/01-definition-of-ready.md](docs/practices/01-definition-of-ready.md) |
| 2 | **Agent Harness** | Give the agent every tool to self-check | [docs/practices/02-agent-harness.md](docs/practices/02-agent-harness.md) |
| 3 | **Ownership and Responsibility** | A human answers for every merged line | [docs/practices/03-ownership-and-review.md](docs/practices/03-ownership-and-review.md) |
| 4 | **Feature Branches and Worktrees** | Small, isolated, traceable changes | [docs/practices/04-branches-and-worktrees.md](docs/practices/04-branches-and-worktrees.md) |
| 5 | **Definition of Done** | A shared, checkable merge gate | [docs/practices/05-definition-of-done.md](docs/practices/05-definition-of-done.md) |
| 6 | **Quality Retrospectives** | See trends, not just snapshots | [docs/practices/06-quality-retrospectives.md](docs/practices/06-quality-retrospectives.md) |
| 7 | **Plan Maintenance** | Fund the upkeep before it funds itself | [docs/practices/07-plan-maintenance.md](docs/practices/07-plan-maintenance.md) |
| 8 | **Automation and Tool Support** | Let machines do the repetitive checking | [docs/practices/08-automation-and-tooling.md](docs/practices/08-automation-and-tooling.md) |

### 4.1 Definition of Ready (DoR)

**Why.** Poor tickets are the most expensive defect source: unclear context, no way to reproduce or test, no expected outcome, contradictions with other requirements, ambiguous language, vague ideas. Late requirement changes turn finished work into waste. Agents make this worse: they will happily implement an ambiguous ticket, confidently and fast.

**How.**
- Treat the DoR as a **guideline, not a bureaucracy**. Balance flexibility and formalism.
- Use **ticket templates** per type ([bug / feature / maintenance](templates/tickets/)) and always state **non-goals**.
- Write acceptance criteria as testable `when ... then ...` statements, split into functional and non-functional.
- Make the agent **check critical DoR criteria before implementing** and **interview you** about implicit, missing or contradictory requirements.
- Let agents browse, create and update tickets (MCP or CLI), so context lives in the ticket and not in a chat window.

Ten roles will read your ticket: creator, triage, product owner, account manager, team lead, developer, tester, reviewer, release team, and every future developer. Humans *and* agents. An extra minute writing it saves roughly ten for the implementer.

### 4.2 Agent Harness

**Why.** The harness is everything around the model: instructions, tools, feedback loops, context. A better harness lets the agent build a better theory of your system, reach good solutions with fewer tokens, and arrive at review with the cheap problems already fixed.

**How (shift quality gates left).**
1. Engineer the harness: `AGENTS.md`, skills, MCP servers ([starter](templates/AGENTS.md)).
2. Use **git worktrees** so parallel agents do not collide.
3. Provide **fast local feedback**: static analyzers, fully automated test suites, profilers, coverage recording, formatters the agent can run.
4. Provide **code exploration tools** (code graph, AST search) so the agent does not guess.
5. Make knowledge accessible: past and present tickets, product vision and roadmap, Architecture Decision Records, merge requests and pipelines.
6. Link artifacts: decision, implementation and test should point at each other.
7. Work **test-driven** wherever possible.
8. Encode your own rules as machine checks: code patterns (Semgrep, ESLint/OxLint), architecture rules (ArchUnit, Konsist, ESLint boundaries), and small custom scripts on a parser such as tree-sitter. Weave them into build scripts and agent skills.

### 4.3 Ownership and Responsibility

**Why.** Agents make mistakes, miss optimal designs, produce code that does not match your mental model, build on their own earlier mistakes, and age your code base faster than you expect. *Responsibility for product quality is a core part of your job.* "The agent wrote it" is not an answer in an incident review.

**How.**
- **Review the agent's best work, not its first draft:** run self-review and simplification passes first; use a *second, different* review tool if available; only then hand over to a human.
- **Still review manually.** Human review shares knowledge, finds bugs before release, improves the harness, and catches the meaningful fraction (on the order of 10 to 20%) of bad agent output.
- **Understand and be able to explain.** Ask the agent to explain what you do not understand; try different visualizations of change sets.
- **Demand correctness evidence:** every acceptance criterion covered by at least one test; tests must fail without the change; bugs reproduced by a failing test first; UI changes shown with screenshots.
- **Close the loop:** every recurring review finding becomes a rule in `AGENTS.md`, a skill, or an automated check.

### 4.4 Feature Branches and Worktrees

**Why.** Traceability (what changed for which issue, and why does this code exist), support for audits and certification, and a predictable place for every change.

**How.**
- One issue, one short-lived branch, one worktree.
- Branch name and commit prefix carry the issue number: `issues/431_short_name`, `#431 Add REST endpoint`.
- Enforce with **git hooks** locally and **push rules** on the server ([hooks/](hooks/)).
- Layout: `product/repository/` plus `product/worktrees/<branch>`; see [`scripts/new-worktree.sh`](scripts/new-worktree.sh).

### 4.5 Definition of Done (DoD)

**Why.** A common quality standard for increments, a communication tool, and better effort estimates.

**How.**
- Pick a **quality goal** and say it out loud. The four levels:
  1. *Do not care.*
  2. *No new quality problems.*
  3. ***Everyone cleans up in the code they change.*** (A realistic target for most teams.)
  4. *No quality problems at all.*
- **The merge request is the quality gate.** Use the DoD as its description template ([`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md)).
- Start from known best practice and refine as you learn.
- This implies **short-lived branches**: a gate on a six-week branch is not a gate.

### 4.6 Quality Retrospectives

**Why.** Some maintenance topics never fit inside one increment; each reviewer sees different things; trends only appear over time; and the DoD itself needs a place to be debated.

**How.** At the end of every sprint and for each release: present metric **trends** (size, findings, duplication, test gaps, effort split by issue type), discuss, **derive maintenance tickets**, plan them into upcoming sprints. Template: [`templates/quality-retrospective.md`](templates/quality-retrospective.md).

### 4.7 Plan Maintenance

**Why.** To avoid decay of code and architecture and the future cost it brings. Cheap evolvability helps humans *and* agents; agents also make maintenance cheaper to execute.

**How.**
- Create maintenance tickets as you go.
- **Reserve a fixed fraction of capacity** (for example 20%).
- Replace `TODO`/`FIXME` comments with tickets.
- Track effort by category (bug / feature / maintenance) and watch the ratio drift.

### 4.8 Automation and Tool Support

**Why.** Humans should spend attention on judgment, not on spotting unused variables.

**How.**
- Run static analysis incrementally on every commit; show new findings **on the merge request**.
- Surface **test gaps**: changed code that no test executed. Upload coverage from day one.
- Put analyzers in the IDE and in the agent's loop (for example an instruction to run the project's pre-commit check before finishing).
- Generate quality reports for retrospectives automatically.
- **A great tool alone is not enough.** Without ownership, DoD and retrospectives, findings pile up and the trend line still climbs. Assign a *quality engineer* role per iteration; remember that in Scrum the *team* is accountable for quality.

---

## 5. Getting started in one afternoon

Time-boxed. Do it in order.

### Hour 1: Foundations
1. Copy [`templates/AGENTS.md`](templates/AGENTS.md) into your project root and fill in build, test, lint and format commands.
2. Copy the ticket templates ([`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE/)) and the [PR template](.github/PULL_REQUEST_TEMPLATE.md).
3. Decide your **quality goal** (level 3 recommended) and write it in the PR template.

### Hour 2: Guardrails
4. Install the hooks: `./scripts/setup-git.sh`.
5. Make sure the agent can run **tests, linter, formatter** with one command each. If it cannot, fix that before anything else.
6. Turn on server-side branch protection: required review, required status checks, no direct pushes to the main line.

### Hour 3: Feedback loops
7. Add one architecture rule and one code-pattern rule as automated checks.
8. Enable coverage recording and a way to see *changed but untested* code.
9. Add a CI job that fails on new findings in changed code.

### Hour 4: Rituals
10. Name a **quality engineer** for the next sprint.
11. Put a **quality retrospective** in the calendar at sprint end.
12. Block **~20%** capacity for maintenance tickets.

Then iterate: every review finding that repeats becomes a rule.

---

## 6. Working safely with agents

Quality and safety are the same discipline seen from two sides. Read [docs/safe-agent-environment.md](docs/safe-agent-environment.md). In short:

- Run agents in a **sandbox or disposable worktree**, never with your production credentials.
- **Least privilege:** read-only tokens by default; write access only to the branch in question.
- **Secrets never enter the context window** or the repository; scan for them in hooks and CI.
- Treat anything the agent reads from the web, issues or dependencies as **untrusted input** (prompt injection).
- Require **human approval** for destructive, networked or irreversible actions.
- Pin and review **dependencies** the agent adds.
- Keep an **audit trail**: branch, commit, ticket and review linked together.

---

## 7. Repository map

```
.
├── README.md                     <- you are here
├── CONTRIBUTING.md
├── LICENSE
├── docs/
│   ├── principles.md             <- quality model, aging, theory building
│   ├── safe-agent-environment.md
│   ├── glossary.md
│   └── practices/                <- one deep dive per practice (01..08)
├── templates/
│   ├── AGENTS.md                 <- starter harness instructions
│   ├── tickets/                  <- bug / feature / maintenance
│   ├── adr-template.md
│   ├── quality-retrospective.md
│   ├── review-checklist.md
│   └── skills/                   <- reusable agent skills (ticket writing, self-review)
├── hooks/                        <- commit-msg and pre-push enforcement
├── scripts/                      <- setup and worktree helpers
└── .github/                      <- PR/issue templates and CI
```

---

## 8. Quick checklists

**Before the agent starts**
- [ ] Ticket meets the DoR (context, expected outcome, acceptance criteria, non-goals)
- [ ] Branch and worktree created with the issue number
- [ ] Agent knows the build, test and lint commands

**Before you open the merge request**
- [ ] Agent self-review and simplification passes done
- [ ] Every acceptance criterion has a test that fails without the change
- [ ] No new findings; findings in touched code addressed
- [ ] You can explain every change in your own words
- [ ] Docs and migrations updated

**Before you merge**
- [ ] Human review done, findings resolved or ticketed
- [ ] DoD boxes all honestly ticked
- [ ] Recurring findings fed back into the harness

---

## 9. Sources and further reading

This playbook is a synthesis of a university lecture on continuous quality in agentic product development (winter term 2026/27), plus general engineering practice.

- ISO/IEC 25000 family (SQuaRE): definition of quality and the product quality model.
- D. L. Parnas, "Software Aging", ICSE 1994.
- P. Naur, "Programming as Theory Building", 1985.
- M. Broy et al., "Demystifying Maintainability", Proc. IWSE 2006.
- D. Steidl et al., "Continuous Software Quality Control in Practice", Proc. ICSME 2014.
- Study on agents in continuous settings: <https://www.alphaxiv.org/abs/2603.13428> (as cited in the source lecture; verify before quoting numbers).
- Definition of Ready: <https://www.scrum.org/resources/blog/walking-through-definition-ready>, <https://www.mountaingoatsoftware.com/blog/the-dangers-of-a-definition-of-ready>
- Definition of Done: <https://www.agilealliance.org/glossary/definition-of-done/>
- Git hooks: <https://git-scm.com/book/en/v2/Customizing-Git-Git-Hooks>
- The Scrum Guide: <https://scrumguides.org/scrum-guide.html>

---

## License

MIT, see [LICENSE](LICENSE). Maintained by [Yassine Bouzaiene](https://github.com/YBouzaiene).
