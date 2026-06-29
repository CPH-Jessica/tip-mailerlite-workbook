#!/usr/bin/env bash
# Pushes this repo to GitHub and enables GitHub Pages.
# Run from inside the tip-mailerlite-workbook folder:
#   bash _build/push-to-github.sh

set -e

REPO_NAME="tip-mailerlite-workbook"
DESCRIPTION="Interactive worksheets for the TIP Mailerlite for Authors class."

echo "==> Cleaning up sandbox artifacts (partial .git, preview PDFs, lock files)..."
rm -rf .git
rm -f .~lock.*.pdf# index.pdf module-1-foundation.pdf lu*.tmp 2>/dev/null || true

echo "==> Initializing git repo..."
git init -b main
git add .
git commit -m "Initial commit — TIP Mailerlite Workbook v1 (June 2026)"

echo ""
echo "==> Creating GitHub repo and pushing..."
gh repo create "$REPO_NAME" --public --source=. --remote=origin --push --description "$DESCRIPTION"

echo ""
echo "==> Enabling GitHub Pages on main branch..."
# Get the authenticated GitHub username
GH_USER=$(gh api user --jq .login)
gh api --method POST "repos/$GH_USER/$REPO_NAME/pages" \
  -f "source[branch]=main" \
  -f "source[path]=/" \
  2>/dev/null || echo "   (Pages may already be configured, or needs manual setup at Settings → Pages)"

echo ""
echo "==> Done!"
echo ""
echo "Your repo:        https://github.com/$GH_USER/$REPO_NAME"
echo "Live worksheets:  https://$GH_USER.github.io/$REPO_NAME/"
echo ""
echo "GitHub Pages can take 1-2 minutes to build the first time."
echo "If the URL is 404, give it a minute and refresh."
