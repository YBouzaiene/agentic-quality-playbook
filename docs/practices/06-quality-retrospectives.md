# 06 · Quality Retrospectives

**Targets:** *Maintainable?*

## Why
- Some maintenance topics cannot be solved inside one increment.
- Each reviewer has a different perspective and different experience.
- **Trends** only emerge over a longer span.
- The team needs a forum to discuss quality habits and the DoD.

## When
End of every sprint; additionally for each major or minor release.

## Who
The **quality engineer** for the iteration prepares it; the whole team attends. In Scrum terms: responsibility for quality sits with the team, even if one person performs the work.

## Agenda (45 to 60 minutes)

1. **Trends (10 min):** size, findings count and density, duplication, test gaps, build/test duration, effort split (bug / feature / maintenance). Direction matters more than level.
2. **Escapes (10 min):** bugs found late or in production; which gate should have caught each?
3. **Agent-specific review (10 min):** recurring review findings on agent code; scope-creep cases; rework rate; token or cost hot spots.
4. **DoD and rules (10 min):** which checks were noisy, which missing? Adjust or disable rules deliberately.
5. **Decisions (10 min):** derive **maintenance tickets**, assign, and plan them into upcoming sprints.

## Outputs
- A short written report (template: [`templates/quality-retrospective.md`](../../templates/quality-retrospective.md))
- New maintenance tickets, already DoR-compliant
- Harness changes (instruction lines, skills, rules)

## Metrics that are worth watching
| Metric | Why |
|---|---|
| New findings per merged change | Is the gate working? |
| Test gap on changed code | Is new code verified? |
| Duplication | Agents copy-paste more than people |
| File and method size | Early sign of structural decay |
| Review rounds per change | Harness or ticket quality |
| Maintenance share of effort | Is the budget actually spent? |
| Escaped defects | Ground truth |

## Evidence from practice
Teams that start continuous control see the findings curve bend: without it the number of findings rises with code size; with it the curve flattens. A dip is not enough, though; the trend must be defended every sprint.
