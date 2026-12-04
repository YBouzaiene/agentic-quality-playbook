# 01 · Definition of Ready

**Targets:** *Needs addressed?* · *Trustworthy?*

## The problem
Tickets that are unclear, untestable, inconsistent or vague get implemented anyway, and agents implement them at machine speed. Rework on finished code is the costliest waste there is.

Typical smells:
- Unclear context, no business reason
- No way to reproduce a bug or test a feature
- No expected outcome
- Contradicts another requirement
- Ambiguous words ("fast", "user-friendly", "etc.")
- Only a vague idea, no decision
- Author and implementer are separated in time and space

## Principle
A guideline, **not** a gate with a stamp. The danger of a rigid DoR is bureaucracy and waiting. The danger of none is waste. Aim for *critical criteria must hold; the rest is judgment*.

## Who reads a ticket (design for all ten)
creator · triage · product owner · account manager · team lead · developer · tester · reviewer · release team · future developers. Plus agents standing in for several of them.

> An extra minute writing a ticket saves about ten minutes for the implementer.

## Minimum DoR (adapt it)
- [ ] Context: who is affected and why now
- [ ] Expected outcome in observable terms
- [ ] Acceptance criteria as `when ... then ...`
- [ ] Non-functional requirements where relevant (scale, performance, security)
- [ ] **Non-goals** stated
- [ ] Reproduction steps (bugs) or user story (features) or problem statement (maintenance)
- [ ] No known conflict with existing requirements
- [ ] Priority and owner known

## Acceptance criteria format

```
# Functional
General:
- when <action> then <expected result>.
Given <dataset 1>
- when <action> then <expected result>.

# Non-Functional
General:
- <measurable constraint>
Given <large dataset>
- <performance or storage expectation>
```

Give criteria stable IDs (`{#Ranking}`, `{#NoCoverage}`) so tests, commits and review comments can reference them.

## Using agents on the DoR
- Skill: [`ticket-writing`](../../templates/skills/ticket-writing/SKILL.md) holds your templates and rules.
- Before coding, the agent **checks the ticket against the DoR** and lists gaps.
- Ask the agent to **interview you**: "Which requirements are implicit, inconsistent or missing? What is out of scope?"
- Give the agent ticket access (MCP or CLI) to read history and update tickets as understanding evolves.

## Anti-patterns
- Tickets that paste a chat log
- "See conversation" instead of context
- Acceptance criteria that restate the title
- Treating the DoR as a reason to refuse work instead of a prompt to clarify it
