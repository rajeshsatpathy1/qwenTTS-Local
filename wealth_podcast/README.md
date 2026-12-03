# Slow Money: a daily audio podcast about personal-finance books

A small, reproducible example of turning book-inspired scripts into a podcast with the Qwen TTS pipeline in this repo. One designed host voice, one MP3 per episode.

This folder holds the method, the outline and the tooling. The finished scripts and audio are not published here.

## What is in here

| File | Purpose |
| --- | --- |
| `OUTLINE.md` | Episode-by-episode plan for six books, 19 weekday episodes in December |
| `WRITING_GUIDE.md` | How to write scripts that sound good aloud, and how to avoid the "loopy" AI-writing pattern |
| `voices.json` | The designed host voice (no cloned recording needed) |
| `render_episode.ps1` | One command: script to merged WAV to MP3 |

## Quick start (Windows, NVIDIA GPU, project `.venv` set up)

```powershell
.\wealth_podcast\render_episode.ps1 -Script wealth_podcast\scripts\ep01_my-script.txt -Name ep01_2026-12-04_psychology-of-money
```

Output lands in `wealth_podcast/output/<Name>/`, and the MP3 is copied to `wealth_podcast/phone_sync/` so a cloud-synced folder can pick it up. Both folders are git-ignored.

## Script format

Same as the main project: `[Host]: text` per line, lines starting with `#` are cue notes. Use one paragraph per line so pauses fall inside a thought.

## Voice consistency

The designed voice is generated once and cached in `wealth_podcast/voice_cache/`. The render script reuses it for every episode so the host sounds the same each day. Delete that folder to design a new voice.

## Notes from testing

- Model: Qwen3-TTS 1.7B on an 8 GB laptop GPU works. Expect roughly 3 minutes of render time per minute of audio.
- A designed voice avoided the dropped vowels and word endings heard with a cloned recording.
- One sentence per line made the audio sound metronomic. Paragraph-sized lines fixed most of it. See `WRITING_GUIDE.md`.

## Disclaimer

Educational content only, not personal financial advice. Scripts paraphrase the books in original words and do not reproduce book text.
