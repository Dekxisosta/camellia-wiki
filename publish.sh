#!/usr/bin/env bash
# Publishes this wiki to https://github.com/Dekxisosta/camellia-wiki
# Run from anywhere:  ./publish.sh   (Windows: use Git Bash, or run publish.ps1)

set -e

REPO_URL="https://github.com/Dekxisosta/camellia-wiki.git"
REPO_SLUG="Dekxisosta/camellia-wiki"
BRANCH="main"
MESSAGE="${1:-Update wiki}"

cd "$(dirname "$0")"

if ! command -v git >/dev/null 2>&1; then
  echo "Git is not installed. Install it from https://git-scm.com and try again."
  exit 1
fi

if [ ! -d .git ]; then
  git init
fi

git add -A

if git diff --cached --quiet; then
  echo "Nothing new to commit."
else
  git commit -m "$MESSAGE"
fi

git branch -M "$BRANCH"

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi

git push -u origin "$BRANCH"

# Optional: turn on GitHub Pages automatically if the GitHub CLI is installed and logged in.
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  gh api -X POST "repos/$REPO_SLUG/pages" \
    -f "source[branch]=$BRANCH" -f "source[path]=/" >/dev/null 2>&1 \
    && echo "GitHub Pages enabled." \
    || echo "GitHub Pages was already enabled, or could not be enabled automatically."
else
  echo
  echo "Next step: on GitHub open Settings > Pages, choose 'Deploy from a branch',"
  echo "pick '$BRANCH' and '/ (root)', then save."
fi

echo
echo "Done. Your site will be at: https://Dekxisosta.github.io/camellia-wiki/"
