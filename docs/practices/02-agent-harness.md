# 02 · Agent Harness

**Targets:** *Trustworthy?* · *Explainable?* · *Maintainable?*

## Purpose
1. Let the agent build the best possible theory of the system.
2. Let it reach a quality solution efficiently (tokens, time, energy).
3. Relieve the review bottleneck: the human sees a solution that already passed every automatic check.

## The harness stack

| Layer | Examples | Notes |
|---|---|---|
| Instructions | `AGENTS.md` | Short, current, imperative. Commands first |
| Skills | ticket writing, self-review, release notes | Loaded on demand; keep each focused |
| Tools / MCP | issue tracker, code host, docs | Read *and* write where safe |
| Feedback loops | tests, linters, type checker, formatter, profiler, coverage | **Runnable by the agent, locally, fast** |
| Exploration | code graph, AST search, text search | Prevents guessing |
| Knowledge | tickets, roadmap, ADRs, MRs, pipelines | Make everything you know reachable |

## Checklist
- [ ] `AGENTS.md` lists exact commands: build, test (all and single), lint, format
- [ ] One command each for tests, lint, format; documented exit codes
- [ ] Worktree per task
- [ ] Coverage recording works locally
- [ ] Static analysis runs locally on the changed files
- [ ] Architecture rules automated
- [ ] Code-pattern rules automated
- [ ] ADR folder exists and is referenced from `AGENTS.md`
- [ ] Ticket system and code host reachable by the agent
- [ ] Instruction to work test-first

## Encode your rules as machines can check

| Kind | Tooling examples |
|---|---|
| Code patterns | Semgrep, ESLint, OxLint |
| Architecture consistency | ArchUnit (JVM), Konsist (Kotlin), ESLint boundaries (TS) |
| Custom checks | Small scripts on tree-sitter or another parser |

Wire them into **both** build scripts and agent skills so they run in every loop.

### Example: a layering rule (pseudo-ArchUnit)
```
classes in "..ui.." must not depend on classes in "..persistence.."
```
A rule like this is cheap to write and prevents a whole category of agent shortcuts.

## Harness hygiene
- **Delete** stale instructions. A wrong instruction costs more than a missing one.
- Keep `AGENTS.md` under a page; put detail in linked docs and skills.
- When a reviewer writes the same comment twice, add a rule.
- Measure: tokens per merged change, review rounds per change, rework rate.

## Link artifacts
Decision ↔ implementation ↔ test should point at each other: ADR links to the ticket, the commit mentions the ADR, the test names the acceptance-criterion ID.

## Template
See [`templates/AGENTS.md`](../../templates/AGENTS.md).
