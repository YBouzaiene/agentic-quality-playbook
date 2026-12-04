# 08 · Automation and Tool Support

**Targets:** *Trustworthy?* · *Maintainable?* · *Compliant?*

## Principle
Machines check what is checkable; humans judge what is not. Every minute a reviewer spends on formatting is a minute not spent on design.

## What to automate

| Concern | Automation |
|---|---|
| Style | Formatter the agent and the IDE both run |
| Code anomalies, smells, security patterns | Static analysis, locally and in CI |
| Duplication | Clone detection |
| Architecture | Rule checkers (see practice 2) |
| Test adequacy | Coverage and **test-gap** analysis on changed code |
| Traceability | Hooks and push rules (practice 4) |
| Reporting | Trend dashboards and generated retrospective reports |

## Where to run it

```
editor / agent loop   (seconds)   formatter, linter, quick tests, local analysis
pre-commit / pre-push (seconds)   hooks, secret scan, branch & message rules
merge request CI      (minutes)   full tests, coverage upload, analysis on changed code, annotations
nightly / release     (hours)     full analysis, mutation/perf/security suites, reports
```

Rule: **a check should exist as far left as it can run**, and never only on the right.

## Merge-request annotations
Show new findings and test gaps *as comments or a status on the merge request*. Developers react to what they see where they work.

## Upload everything
Static-analysis results from external tools, coverage reports and test results should flow into one place per project. Start collecting coverage **from the first sprint**; retrofitting history is impossible.

## Put checks into the agent's loop
In `AGENTS.md`: "Before declaring a task finished, run `<project check command>` and fix every finding in changed code." Make the check command exit non-zero on failure so the agent cannot ignore it.

## A tool is not a process
Without ownership, a DoD and retrospectives, findings accumulate and the trend line still climbs. The tool provides **visibility**; the team provides **decisions**.

Tool adoption steps that work:
1. Name a **quality engineer** per sprint.
2. Set up the analysis profile in sprint 1.
3. Start coverage collection immediately.
4. Install editor integrations.
5. Address findings annotated on merge requests.
6. Run a quality retrospective at the end of every sprint.
7. Take findings seriously, or consciously adjust or disable the rule. Silence by neglect is the worst option.
