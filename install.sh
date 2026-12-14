#!/usr/bin/env bash
# Installs the veebi toolkit into Claude Code (user scope, every project).
# Usage: bash install.sh          -> core plugins
#        bash install.sh --all    -> also superpowers (heavier, ~1-2k tokens per session)
set -e
claude plugin marketplace add veebikaskkk/claude-toolkit 2>/dev/null || claude plugin marketplace update veebi
for p in toolkit code-intel video free-ai remotion; do
  claude plugin install "$p@veebi" || true
done
if [ "$1" = "--all" ]; then claude plugin install superpowers@veebi || true; fi
echo "Done. Restart Claude Code. In a session, /toolkit shows what is available."
