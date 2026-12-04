# Contributing

Thanks for helping improve this playbook.

## What belongs here
- Practices that keep quality high in agentic engineering, with a clear *why* and *how*
- Templates and scripts that are tool-agnostic and safe by default
- Corrections, sharper wording, better examples

## What does not
- Vendor promotion or tool-specific tutorials without a generic equivalent
- Unsourced numbers presented as fact

## Workflow
1. Open an issue using the matching template (the repo eats its own dog food).
2. Run `./scripts/setup-git.sh` once, then `./scripts/new-worktree.sh <issue> <name>`.
3. Keep changes small; one topic per pull request.
4. Fill in the pull-request template honestly.
5. CI must pass (structure, link check, ShellCheck).

## Style
- English, plain and direct, active voice
- Every practice states **why**, **how**, and **anti-patterns**
- Prefer checklists and tables over long prose
- Claims with numbers need a source or the word "approximately"

## Commit messages
`#<issue> Imperative summary`, e.g. `#12 Add ADR template`.
