#!/bin/bash
# sync-github.sh - Sync code with Traderz-AI GitHub Desktop repo
# Prerequisites: GitHub Desktop installed and repo cloned locally

set -e

REPO_PATH="/Users/aryansharda/clawd.bot" # Adjust if your repo is elsewhere
cd "$REPO_PATH"

echo "Pulling latest changes from GitHub..."
git pull origin main

echo "Pushing local changes to GitHub..."
git add .
git commit -m "Automated sync from deploy script" || echo "No changes to commit."
git push origin main

echo "Sync complete."
