#!/usr/bin/env bash
# One-time setup for a clone: activates the repository's git hooks.
#
# Optional identity (applies to THIS repository only):
#   GIT_USER_NAME="Your Name" GIT_USER_EMAIL="you@example.com" ./scripts/setup-git.sh
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
cd "$root"

chmod +x hooks/* scripts/*.sh
git config core.hooksPath hooks
echo "✔ hooks activated (core.hooksPath=hooks)"

if [[ -n "${GIT_USER_NAME:-}" ]]; then
  git config user.name "$GIT_USER_NAME"
  echo "✔ local user.name set"
fi
if [[ -n "${GIT_USER_EMAIL:-}" ]]; then
  git config user.email "$GIT_USER_EMAIL"
  echo "✔ local user.email set"
fi

echo
echo "Active identity: $(git config user.name || echo '<unset>') <$(git config user.email || echo '<unset>')>"
echo "Tip: use your GitHub noreply address if you do not want a personal email in public history."
