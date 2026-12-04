#!/usr/bin/env bash
# Create a branch + worktree for an issue.
#
# Usage: scripts/new-worktree.sh <issue-number> <short_name> [type]
#   type: issues (default) | feature | bug | maint
# Example: scripts/new-worktree.sh 431 rest_endpoints issues
#
# Layout (sibling of the repository directory):
#   product/repository/   <- this clone
#   product/worktrees/<type>_<issue>_<short_name>/
set -euo pipefail

if [[ $# -lt 2 ]]; then
  sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'
  exit 1
fi

issue="$1"; name="$2"; type="${3:-issues}"

[[ "$issue" =~ ^[0-9]+$ ]]            || { echo "error: issue must be a number" >&2; exit 1; }
[[ "$name"  =~ ^[a-z0-9_]+$ ]]        || { echo "error: short_name must match [a-z0-9_]+" >&2; exit 1; }
[[ "$type"  =~ ^(issues|feature|bug|maint)$ ]] || { echo "error: type must be issues|feature|bug|maint" >&2; exit 1; }

root="$(git rev-parse --show-toplevel)"
branch="${type}/${issue}_${name}"
dir="$(cd "$root/.." && pwd)/worktrees/${type}_${issue}_${name}"
base="${BASE_BRANCH:-$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##' || echo main)}"

mkdir -p "$(dirname "$dir")"
git fetch --quiet origin "$base" 2>/dev/null || true
git worktree add -b "$branch" "$dir" "origin/${base}" 2>/dev/null || git worktree add -b "$branch" "$dir" "$base"

echo "✔ branch   : $branch"
echo "✔ worktree : $dir"
echo "Next: cd \"$dir\" and start your agent there."
