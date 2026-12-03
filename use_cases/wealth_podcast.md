# Use case: a daily finance podcast from book ideas

Turn paraphrased book ideas into a short daily audio episode with one designed voice, all on a local GPU.

```mermaid
flowchart LR
    A[Book outline<br/>OUTLINE.md] --> B[Draft script<br/>storyteller tone]
    B --> C{Sounds loopy?<br/>WRITING_GUIDE.md}
    C -- yes --> B
    C -- no --> D[Render with Qwen TTS<br/>designed host voice]
    D --> E[Merge chunks to WAV]
    E --> F[Convert to MP3]
    F --> G[Synced folder<br/>to phone]
```

## Steps

1. **Outline:** pick the book and the one idea for the episode.
2. **Script:** write flowing paragraphs, one `[Host]:` line each, ending with reflection questions.
3. **Check:** rewrite anything that repeats one sentence shape or restates its point.
4. **Render:** `wealth_podcast/render_episode.ps1` runs steps D to F in one command.
5. **Listen:** copy the MP3 to a cloud-synced folder.

## Result

Episode 1, *The Psychology of Money*, 5 min 40 s, 192k MP3, rendered on an 8 GB laptop GPU:

[Listen: ep01_2026-12-04_psychology-of-money.mp3](../samples/outputs/wealth_podcast/ep01_2026-12-04_psychology-of-money.mp3)

Educational content only, not personal financial advice.
