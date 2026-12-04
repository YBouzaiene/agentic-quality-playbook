# 04 · Feature Branches and Worktrees

**Targets:** *Explainable?* · *Compliant?*

## Why link every branch and commit to an issue
- **Traceability:** what changed to realize this issue?
- **Maintenance and audits:** why does this code exist?
- **Structure:** a convention for where changes live.

## Conventions
| Item | Pattern | Example |
|---|---|---|
| Branch | `<type>/<issue>_<short_name>` | `issues/431_rest_endpoints` |
| Commit | `#<issue> <imperative summary>` | `#431 Add REST endpoints and implementation` |
| Merge request title | `<issue> <summary>` | `431 REST endpoints` |

Allowed types in the provided hooks: `issues`, `feature`, `bug`, `maint`.

## Enforce, do not hope
1. **Client side:** git hooks in [`hooks/`](../../hooks/): `commit-msg` checks the prefix, `pre-push` checks the branch name. Install with `scripts/setup-git.sh`.
2. **Server side:** push rules or branch-name protection on your code host so bypassing local hooks does not work.
3. **CI:** a job that rejects merge requests without an issue link.

## Long-lived branches are a smell
Your merge request is your quality gate (practice 5). A gate on a branch that lives for weeks is late and huge. Prefer many small branches; use feature flags for incomplete features.

## Worktrees: one directory per branch

```
product/
├── repository/              <- main clone (stays on the main line)
└── worktrees/
    ├── issues_431_rest_endpoints/
    └── bug_512_null_on_labels/
```

Why they matter with agents:
- Several agents can work in parallel without stepping on each other.
- A failed experiment is `rm -rf` of one directory.
- Build output, indexes and local state stay isolated per task.
- The agent's blast radius is one worktree.

Create one with:
```bash
./scripts/new-worktree.sh 431 rest_endpoints issues
```

Remove it after merge:
```bash
git worktree remove ../worktrees/issues_431_rest_endpoints
git branch -d issues/431_rest_endpoints
```

## Release lines (optional model)
```
main ─────────────────────────────────────►
   \__ release/9.1 (RC1, RC2, RC3, then 9.1.x fixes)
   \__ release/9.2 ...
feature/bug/risky branches ──► merge request (gate = DoD) ──► target line
```
Risky changes go to their own branch with extra review.
