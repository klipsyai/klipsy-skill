# Klipsy AI — Agent Skill

Generate images, videos, voiceovers and ready-to-publish creative assets — coloring books, t-shirt / print-on-demand designs, children's storybooks, social ads, carousels, restyles, photo restoration, memes & stickers — straight from your AI agent with [Klipsy](https://app.klipsy.ai) (40+ models).

Works with **Claude Code, Cursor, Codex** and any agent that can run `curl`.

## Install

```bash
npx skills add klipsyai/klipsy-skill
```

Or copy `SKILL.md` + `scripts/` into your agent's skills folder.

## Setup

1. Get a Klipsy API key: **https://app.klipsy.ai → Account → API keys → Create key**
2. Export it:
   ```bash
   export KLIPSY_API_KEY="klp_live_xxxxxxxx"
   ```

## Use

Just ask your agent in plain language:

> "Generate a cinematic image of a red fox in the snow."
> "Design a vintage t-shirt that says Adventure Awaits."
> "Make a 6-page coloring book of cute dinosaurs."
> "Turn this photo into anime: <url>"

Or call directly:

```bash
scripts/klipsy.sh tools                                   # list every tool
scripts/klipsy.sh generate_image '{"prompt":"a red fox in the snow"}'
```

Generations run on your Klipsy account and use your credits. Results appear in your library at https://app.klipsy.ai.

## License

MIT
