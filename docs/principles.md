# Principles

The ideas that justify every practice in this playbook.

## 1. Quality is relative to needs

ISO/IEC 25000 defines quality as the capability to satisfy **stated or implied** needs. Two consequences:

- Stated needs are in the ticket. *Implied* needs (performance, security, "it should not corrupt my data") are not, so someone has to think of them. Agents will not unless asked.
- "Good code" in the abstract does not exist. A solution is good relative to its users, its operators and its future maintainers.

## 2. Nine facets, one hidden foundation

Functional suitability, interaction capability, performance efficiency, compatibility, reliability, security, safety, flexibility and maintainability. Maintainability is the foundation: it determines the price of improving every other facet.

## 3. Aging is the default

| Force | Mechanism | Agent angle |
|---|---|---|
| Lack of movement | The world changes; unchanged software loses value | Agents make adaptation cheap, so there is less excuse to stand still |
| Ignorant surgery | Changes made without respecting structure degrade it | Agents change many files fast and miss side effects |

You cannot prevent aging. You can only **intervene continuously**: small, regular corrections beat heroic rewrites.

## 4. Theory building

Programming is the activity of building a *theory of the problem* and a *theory of the solution*, and the quality of the result is the fit between them.

Implications for agentic work:

1. A prompt is not a theory. A good ticket, an ADR and a clear architecture description *are* shareable theories.
2. Agent output is a **hypothesis** about your theory. Review is theory verification.
3. If nobody on the team can explain the change, the theory exists nowhere. That is the real danger of unreviewed generated code.
4. Explaining code (to a colleague, to the agent, in a PR description) is also how humans *learn* the system. Do not outsource all of it.

## 5. Confidence is not evidence

Language models and confident people share a failure mode: fluent, convincing, wrong. Treat statements in agent output ("this is O(n log n)", "all edge cases are handled") as claims to be verified by tests, analyzers, or reading the code.

## 6. Feedback speed beats feedback volume

A check that runs in two seconds in the agent's loop is worth more than a perfect check that runs overnight in CI. Both are needed, but push every check as far left as it will go.

## 7. Humans own outcomes

Agents are tools; accountability stays with people and teams. In a Scrum setting the *team* is accountable for quality, even if one member performs the checks.
