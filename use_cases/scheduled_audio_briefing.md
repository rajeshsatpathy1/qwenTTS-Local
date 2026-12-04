# Use case: a scheduled audio briefing from sources you follow

Run the same pipeline on a schedule so new information is summarized and read to you, and only the important parts reach you.

```mermaid
flowchart LR
    S[Scheduled task<br/>daily or weekly] --> I[Collect inputs<br/>YouTube channels,<br/>watchlist, feeds]
    I --> F{Anything<br/>important?}
    F -- no --> Q[Stay quiet<br/>or one-line note]
    F -- yes --> W[Write short script<br/>storyteller tone]
    W --> R[Render with Qwen TTS]
    R --> M[MP3 to synced folder<br/>plus notification]
    M --> L[You listen and<br/>adjust the filters]
    L --> S
```

## Ideas for inputs

- **YouTube channels you follow:** new uploads summarized from transcripts, with only the ones that match your interests surfaced.
- **A financial watchlist:** notable moves, filings or news on the names you track, reported as information rather than instructions.
- **Your own notes:** a weekly recap of what you decided and what is still open.

## How it works with an agent

1. Describe your interests and what counts as important in a short private brief.
2. Ask an AI coding agent such as Claude Code to set up a scheduled task that gathers the inputs and applies that filter.
3. When something clears the bar, the agent drafts a short script using the writing guide, then renders it with `wealth_podcast/render_episode.ps1`.
4. You get an MP3 in your synced folder, and a quiet day produces nothing or a single line.

## Things to decide first

- **Machine must be on.** Rendering uses the local GPU and takes roughly three minutes per minute of audio, so schedule it for when the computer is awake and idle.
- **Review before trusting.** Start with a human check on every briefing, then loosen it once the filter is right.
- **Information, not advice.** The briefing reports what happened. It does not tell you to buy or sell, and it is not personal financial advice.
- **Keep private lists private.** Your watchlist and brief belong in git-ignored files.

See also: [daily finance podcast](wealth_podcast.md).
