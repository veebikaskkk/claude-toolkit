---
description: Show which toolkit tools are installed, then work in toolkit mode (token-saving routing)
argument-hint: "[task | usage | update]"
---

Load the `toolkit` skill and follow it for the rest of this session.

Argument: `$ARGUMENTS`

- Empty: in one short table, list which of these are available here: serena, context7, gemini-cli, elevenlabs (MCP, found with ToolSearch), superpowers, remotion and ai-video skills, `uvx`, `npx`, `ffmpeg`, `gemini` CLI, and whether `ELEVENLABS_API_KEY` and `GEMINI_API_KEY` are set (never print their values). For anything missing, give the one command that installs it. Nothing else.
- `usage`: run `npx -y ccusage@latest daily --compact` and show the result in a short summary.
- `update`: run `claude plugin marketplace update veebi`, then say that a restart applies it.
- Anything else: treat it as the task. Route it through the toolkit table and start.
