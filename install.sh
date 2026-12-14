#!/usr/bin/env bash
# Installs the veebi toolkit into Claude Code (user scope, every project).
# Usage: bash install.sh
set -e
claude plugin marketplace add veebikaskkk/claude-toolkit 2>/dev/null || claude plugin marketplace update veebi
for p in toolkit code-intel video free-ai remotion superpowers; do
  claude plugin install "$p@veebi" || true
done
echo "Done. Restart Claude Code. In a session, /toolkit shows what is available."
