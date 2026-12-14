---
name: ai-video
description: Produces AI videos in code, with voiceover, captions, music and sound effects. Use for any request to make, edit or automate a video, a voiceover, TTS, voice cloning, a short or reel, subtitles, music or SFX, and for building a video-generation pipeline for clients.
---

# AI video production

## Choose the path

| Goal | Path |
|---|---|
| A one-off video for a client, with polished motion graphics | Remotion (React). Load the Remotion skills (`remotion-create`, `remotion-best-practices`). |
| A full agency workflow with templates, brands and a review loop | Clone `digitalsamba/agent-video-toolkit` (depth 1) and work inside it. It has its own CLAUDE.md, `/video` and `/generate-voiceover` commands. |
| Many shorts from topics in bulk (an automated pipeline) | A Python script: ElevenLabs SDK → stock clips or images → moviepy/ffmpeg. Use `harry0703/MoneyPrinterTurbo` as a reference. |
| Only cutting, joining, resizing or burning in subtitles | Plain `ffmpeg`. |

## Audio: ElevenLabs

- Small jobs while working (a few lines, test voices): ElevenLabs MCP tools `text_to_speech`, `search_voices`, `text_to_sound_effects`, `compose_music`, `voice_clone`, `speech_to_text`. Call `check_subscription` before big batches, since characters cost money.
- Production code or bulk work: the `elevenlabs` Python SDK (`pip install elevenlabs`). Get the current model id from Context7 or from `client.models.list()` instead of hard-coding one from memory.
  - For captions, use `client.text_to_speech.convert_with_timestamps(...)`: it returns character-level alignment, so no separate transcription is needed.
  - Cache each generated clip by a hash of (text, voice, model) so a re-render never pays twice.
- Estonian voiceover: use a multilingual model and test 1–2 voices on one sentence before generating the full script.
- The key comes from the `ELEVENLABS_API_KEY` env var. Never write it into a file or a commit.

## Pipeline order (cheap first)

1. Script: write it and get it approved before spending any TTS characters.
2. Voiceover: generate per scene, with timestamps.
3. Timeline: scene durations come from the audio lengths.
4. Visuals: render a 5-second preview or a single still (`npx remotion still`) before the full render.
5. Render: `npx remotion render`, or ffmpeg with `-preset veryfast` for drafts.
6. Check the output with `ffprobe` (duration, resolution, audio stream) before saying it is done.

## Delivery defaults

- Shorts/Reels/TikTok: 1080×1920 at 30 fps. YouTube: 1920×1080. H.264 + AAC, `-movflags +faststart`.
- Burned-in captions for social; also produce an `.srt`.
- Put outputs in `out/` and keep source assets in `public/` (Remotion) or `assets/`.
