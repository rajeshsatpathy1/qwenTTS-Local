# Use case: a daily finance podcast from book ideas

Turn paraphrased book ideas into a short daily audio episode with one designed voice, all on a local GPU, written around *you* rather than a generic listener.

```mermaid
flowchart LR
    P[Persona inputs<br/>goals, resume, projects] --> B
    A[Book outline<br/>OUTLINE.md] --> B[Draft script<br/>storyteller tone]
    B --> C{Sounds loopy?<br/>WRITING_GUIDE.md}
    C -- yes --> B
    C -- no --> D[Render with Qwen TTS<br/>designed host voice]
    D --> E[Merge chunks to WAV]
    E --> F[Convert to MP3]
    F --> G[Synced folder<br/>to phone]
    G --> H[Listen, give feedback]
    H --> B
```

## Step 0: Give the writer your persona

Before any script is drafted, feed the writer (Claude, in this case) a short private brief about the listener:

- **Financial goals:** what you are saving toward and the time frame.
- **Resume and work history:** the skills, tools and projects you use every day.
- **Context and constraints:** things the writer must not assume, such as salary, debts or benefits.

This brief stays local and git-ignored. Its job is to let the script reach for analogies from the listener's own world. For an engineer, a payday transfer becomes a scheduled job, a money log becomes a system log, and a crash plan becomes an outage runbook. The same book idea lands harder when it is told in a language you already think in.

Each "for you" section is also conditional ("I do not know your income or benefits"), and every episode ends with questions drawn from that episode's own ideas and your analogies, not a generic quiz.

## How the process improved the result

| Version | What it sounded like | What changed |
| --- | --- | --- |
| v1 | One short sentence per line, a pause after each, then a moral. Felt loopy and mechanical. | Baseline. |
| v2 | Paragraph-sized lines joined with "but", "because", "which is why". | Storyteller tone. |
| v3 | Same tone, one more reflection on luck, a clearer closing set of questions, about 6 minutes. | Length and ending tuned. |

### Why the storyteller tone helps

- **One thread, not a checklist.** A story carries the listener from a person or scene to the idea, so the idea feels earned instead of announced.
- **Natural pacing for TTS.** Long, connected sentences let pauses fall inside a thought. Short repeated sentences made every pause identical, which is what read as "loopy".
- **Less signposting.** The host stops saying "here is the point" and simply tells the story, which is easier to follow by ear.
- **Easier to remember.** Concrete people (a janitor who left millions, a bankrupt executive, a friend who died young) stick better than a list of principles.
- **Honest about uncertainty.** Luck and risk are told as part of the story, so the lesson is humility, not a formula.
- **A real ending.** Closing questions give the listener something to act on, instead of a repeated catchphrase.

## Steps

1. **Persona:** write the private brief (goals, resume, constraints).
2. **Outline:** pick the book and the one idea for the episode.
3. **Script:** flowing paragraphs, one `[Host]:` line each, personal analogies, ending with relevant questions.
4. **Check:** rewrite anything that repeats one sentence shape or restates its point.
5. **Render:** `wealth_podcast/render_episode.ps1` runs render, merge and MP3 in one command.
6. **Listen and refine:** copy the MP3 to a synced folder, then feed back what you want changed.

## Result

Episode 1, *The Psychology of Money*, 5 min 40 s, 192k MP3, rendered on an 8 GB laptop GPU:

[Listen: ep01_2026-12-04_psychology-of-money.mp3](../samples/outputs/wealth_podcast/ep01_2026-12-04_psychology-of-money.mp3)

## Where this goes next

The same pipeline can run as a scheduled task that reads sources you follow, such as YouTube channels or a financial watchlist, and sends you an audio note only when something important surfaces. See [scheduled audio briefing](scheduled_audio_briefing.md).

Educational content only, not personal financial advice.
