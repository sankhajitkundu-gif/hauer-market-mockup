#!/usr/bin/env bash
# Deploy this folder to a new GitHub repository and turn on GitHub Pages.
#
# Prerequisites:
#   1) GitHub CLI installed:  brew install gh   (Mac)  or  https://cli.github.com
#   2) Authenticated:         gh auth login
#
# Usage:
#   ./deploy.sh <repo-name>
# Example:
#   ./deploy.sh hauer-market-mockup

set -euo pipefail

REPO_NAME="${1:-hauer-market-mockup}"

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI (gh) is not installed."
  echo "Install with:  brew install gh"
  echo "Then run:      gh auth login"
  echo "Then re-run:   ./deploy.sh $REPO_NAME"
  exit 1
fi

# Ensure git identity is set (uses your GitHub login if available)
GH_USER=$(gh api user -q .login)
GH_NAME=$(gh api user -q .name 2>/dev/null || echo "$GH_USER")
GH_EMAIL=$(gh api user/emails -q '.[0].email' 2>/dev/null || echo "$GH_USER@users.noreply.github.com")
git config user.name  "$GH_NAME"
git config user.email "$GH_EMAIL"

# Create the repo on GitHub (public) and push this folder to it
gh repo create "$REPO_NAME" --public --source=. --remote=origin --push

# Enable GitHub Pages from the main branch root
sleep 2
gh api -X POST "repos/$GH_USER/$REPO_NAME/pages" \
  -f "source[branch]=main" \
  -f "source[path]=/" >/dev/null 2>&1 || true

# Print the live URL
echo
echo "✓ Pushed to: https://github.com/$GH_USER/$REPO_NAME"
echo "✓ Pages will be live within ~30 seconds at:"
echo "  https://$GH_USER.github.io/$REPO_NAME/"
echo
echo "If Pages isn't already on, finish in the web UI:"
echo "  Settings → Pages → Source: Deploy from a branch → Branch: main / (root)"
