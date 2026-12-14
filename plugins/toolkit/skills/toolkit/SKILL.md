---
name: toolkit
description: Chooses the cheapest tool that does the job. Use at the start of any multi-step coding task, any AI video or voiceover work, or anything token-heavy (large codebase, long logs, bulk documents, many files). Also use when the user asks which tool or repo to use, or how to save usage or credits.
---

# Toolkit router

Pick the tool for the job. Prefer whatever reads the fewest tokens. Check which tools exist before relying on them (deferred MCP tools: `ToolSearch` with the server name). If a tool is missing, carry on without it and mention the `/plugin install <name>@veebi` that would add it.

## Routing table

| Situation | Use | Plugin |
|---|---|---|
| Find a symbol, its references, or a file's structure in a codebase | Serena MCP (`find_symbol`, `get_symbols_overview`, `find_referencing_symbols`) instead of reading whole files | code-intel |
| Writing code against a library (Remotion, ElevenLabs, React, Next.js…) | Context7 MCP (`resolve-library-id`, then `get-library-docs` with a narrow `topic`) before guessing the API | code-intel |
| Reading or summarizing over ~2000 lines (logs, a whole repo, PDFs, transcripts) where only a conclusion is needed | Gemini through `delegate-cheap` | free-ai |
| A broad search across many files | One `Explore` subagent with `model: "haiku"`, which returns a conclusion, not file dumps | built in |
| Feature work, bug hunt or refactor larger than ~3 files | Superpowers skills: brainstorming, writing-plans, test-driven-development, systematic-debugging | superpowers |
| Video, voiceover, captions, music or SFX | The `ai-video` skill | video |
| Video built in React code | Remotion skills | remotion |
| Estonian law, taxes, contracts | `eesti-oigus` skill (Riigi Teataja, not memory) | eesti |
| An Estonian company or registry code | `ariregister` skill | eesti |
| The user asks what usage costs | Run `npx ccusage@latest daily` (or `session`) | none |

## Token rules (always)

- Read parts of a file (offset/limit, grep) before reading the whole file. Never re-read a file you just edited.
- Do not paste large outputs into context: pipe through `head`, `tail`, `grep` or `wc` first.
- Batch independent tool calls in one turn.
- Choose a small, sure plan over exploring. Ask once if the choice really belongs to the user; otherwise decide.
- For repetitive bulk text work (translating 200 product descriptions, for example), write a script that calls an API, or delegate to Gemini, instead of doing it inline.
- Keep replies short. Put long deliverables in files.

## Reference repos (clone only on demand, shallow: `git clone --depth 1`)

- `digitalsamba/agent-video-toolkit`: a full video workspace with templates, ElevenLabs voice and Remotion.
- `harry0703/MoneyPrinterTurbo`: a reference pipeline from topic to short video.
- `BerriAI/litellm`: one API over many LLMs, for production code that needs model fallback or cost limits.
- `musistudio/claude-code-router`: runs a whole Claude Code session on free or cheap models (the user starts it, not you).
- `yamadashy/repomix`: packs a repo into one file to hand to another model (`npx repomix --compress`).
- `hesreallyhim/awesome-claude-code`: where to look for new tools.
