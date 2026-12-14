---
name: delegate-cheap
description: Hands bulk reading and summarizing to Gemini (free tier) instead of spending Claude usage. Use when a task needs a conclusion from a lot of text, such as a whole repo, long logs, big PDFs, transcripts or many files, and the exact text does not need to enter Claude's context.
---

# Delegate to Gemini

Tools: the `gemini-cli` MCP server (`ask-gemini`; load it with ToolSearch "gemini"). It needs the `gemini` CLI to be installed (`npm i -g @google/gemini-cli`) and a free API key from aistudio.google.com, saved as `GEMINI_API_KEY=...` in `~/.gemini/.env`. The Google-account login no longer works for personal accounts. Gemini reads files only in folders the user has trusted (run `gemini` there once). Free keys only work with Flash-Lite: set `"model": {"name": "gemini-3.5-flash-lite"}` in `~/.gemini/settings.json`, or Gemini hangs while retrying.

## When to delegate

- Summarizing or answering questions over more than ~2000 lines: `ask-gemini` with `@path/to/file` or `@src/` in the prompt, so Gemini reads the files itself. Their text never enters Claude's context.
- First-pass review of a large diff or a whole codebase, to find which files matter.
- Bulk drafting (many product descriptions, translations, captions), with Claude checking samples.

## When not to delegate

- Edits to code: Claude makes them, using Gemini's findings.
- Anything with secrets or private client data the user has not cleared for Google.
- Small files: reading them directly is cheaper than a round-trip.

## How

1. Ask a narrow question and ask for a short, structured answer, such as "list file:line and one sentence each".
2. Verify one or two key claims directly (grep), then act.
3. If the gemini tool is missing or fails, fall back to `npx repomix --compress` plus a haiku-model Explore subagent. Do not retry repeatedly.
