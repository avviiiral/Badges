#!/usr/bin/env bash
# Earns Quickdraw, YOLO, Pull Shark and (with COAUTHOR) Pair Extraordinaire.
# Run inside your clone after `gh auth login`. Running it again creates 2 more PRs.
#   COAUTHOR="Name <their-github-email>" bash earn.sh   # a real person who agreed
set -euo pipefail

[ -z "$(git status --porcelain)" ] || { echo "Commit or stash your changes first."; exit 1; }
git switch main
git pull --ff-only

# Quickdraw: close within 5 minutes of opening
url=$(gh issue create --title "Quickdraw" --body "Opened and closed right away.")
gh issue close "$url"

# Pull Shark (2 merged PRs) + YOLO (merged without review)
for i in 1 2; do
  branch="badge-$(date +%s)-$i"
  git switch -c "$branch"
  echo "- $branch" >> LOG.md
  git add LOG.md
  msg="Add log entry $branch"
  [ -z "${COAUTHOR:-}" ] || msg+=$'\n\n'"Co-authored-by: $COAUTHOR"
  git commit -m "$msg"
  git push -u origin "$branch"
  gh pr create --base main --head "$branch" --fill
  gh pr merge "$branch" --merge --delete-branch
  git switch main
  git pull --ff-only
done
echo "Done. Badges can take up to 24 hours to appear."
