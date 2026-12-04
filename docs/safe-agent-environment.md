# Safe agent environment

Quality without safety is theatre. These measures reduce the blast radius of agent mistakes and of malicious input. They complement the practices in the main README; they are general engineering good practice rather than a quote from any one source.

## Threat model in one paragraph

An agent has the permissions you give it and follows instructions it reads, including instructions hidden in web pages, issue text, dependency READMEs or file contents. It can also simply be wrong. Design as if both will happen.

## Controls

### Isolation
- Run in a **dev container, VM or disposable worktree**. Never in a directory containing unrelated projects or personal files.
- No access to production networks, databases or cloud accounts.
- Separate OS user or container with no sudo.

### Credentials
- **Least privilege tokens**, short-lived, scoped to one repository.
- Secrets live in a secret manager or environment of the *runtime*, not in files the agent can read.
- Add secret scanning to pre-commit and CI. Rotate anything that ever appeared in a prompt or log.

### Permissions and approvals
- Default to **ask before acting** for: deleting files, network calls, installing packages, running unknown scripts, git push, database migrations.
- Allow-list safe read-only commands (tests, linters, `git diff`) to cut approval fatigue.
- Protect the main line on the server: required review, required checks, no force push.

### Untrusted input
- Treat tickets, web content, logs and third-party code as **data, not instructions**.
- If the agent proposes an action that no one in the team asked for, stop and inspect.

### Supply chain
- Review every new dependency: maintainer, age, downloads, license, install scripts.
- Pin versions and use lock files. Prefer versions that have existed for a while.
- Run dependency and license scanners in CI.

### Observability and audit
- Link ticket, branch, commit, review and pipeline (see practice 4).
- Keep agent session logs for sensitive work.
- Tag agent-authored commits (for example a `Co-authored-by:` trailer) so reviews can adjust their attention.

### Compliance evidence
Regulation such as the EU Cyber Resilience Act expects evidence of secure development. Traceability, review records, test evidence, and analyzer reports kept per release are that evidence. Build the habit now, not at audit time.

## Pre-flight checklist

- [ ] Sandbox or disposable worktree
- [ ] Scoped, short-lived credentials
- [ ] Main branch protected
- [ ] Approval required for destructive and network actions
- [ ] Secret scanning active
- [ ] Dependency changes reviewed by a human
