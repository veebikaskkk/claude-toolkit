#!/usr/bin/env bash
# Installs the veebi toolkit into Claude Code, switched OFF everywhere by default.
# It switches on only in folders whose .claude/settings.json enables it (the agentuur repo).
set -e
claude plugin marketplace add veebikaskkk/claude-toolkit 2>/dev/null || claude plugin marketplace update veebi
for p in toolkit code-intel video free-ai eesti remotion superpowers; do
  claude plugin install "$p@veebi" --scope user || true
  claude plugin disable "$p@veebi" --scope user || true
done
echo "Done. Open Claude Code in your agentuur folder to use the toolkit."
