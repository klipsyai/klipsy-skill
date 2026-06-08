---
name: klipsy
description: Generate images, videos, voiceovers, and print-ready creative assets (coloring books, t-shirt/POD designs, children's storybooks, social ads, carousels, restyles, photo restoration, memes & stickers) with Klipsy AI (40+ models). Use whenever the user wants to create or edit visual/audio media, e.g. "make an image of…", "generate a video…", "design a t-shirt…", "create a coloring book…", "turn this photo into anime…", "write a storybook…". Runs on the user's Klipsy account and returns hosted asset URLs.
---

# Klipsy AI

Klipsy turns prompts into finished media on the user's Klipsy account (credits = the user's balance). Everything below works in any agent that can run `curl` — no extra install.

## Setup (once)

The user needs a Klipsy API key:
1. Sign in at **https://app.klipsy.ai** → **Account → API keys → Create key**.
2. Copy the `klp_live_…` key and export it:
   ```bash
   export KLIPSY_API_KEY="klp_live_xxxxxxxx"
   ```
If `KLIPSY_API_KEY` is not set, ask the user for their key (or point them to the page above) — never invent one.

All requests authenticate with `Authorization: Bearer $KLIPSY_API_KEY`.

## Quick start — REST API (image / video / speech)

Simple OpenAI-style endpoints. Base URL: `https://app.klipsy.ai`.

**Image:**
```bash
curl -s https://app.klipsy.ai/api/v1/images/generations \
  -H "Authorization: Bearer $KLIPSY_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"prompt":"a red fox in a snowy forest, cinematic","model":"nano-banana-pro","aspectRatio":"16:9","numOutputs":1}'
# → { "data": [ { "url": "https://..." } ], "model": "...", "credits_used": N }
```
Fields: `prompt` (required), `model` (default `nano-banana-pro`), `aspectRatio` (`1:1`,`16:9`,`9:16`,`4:3`,`3:4`,`21:9`), `resolution` (`1K`,`2K`,`4K`), `numOutputs` (1–4).

**Video:** `POST /api/v1/videos/generations` — `{"prompt":"…","model":"kling"}` (video can take minutes).
**Speech:** `POST /api/v1/speech/generations` — `{"text":"…","voice":"Kore"}`.

Always show the user the returned `url`(s). On HTTP 401 → bad/missing key. On 402 → out of credits (top up at app.klipsy.ai).

## Full toolset — MCP endpoint (creative tools)

For everything beyond plain image/video/speech, call the Klipsy MCP endpoint (JSON-RPC) with the same key. Helper script: `scripts/klipsy.sh <tool> '<json-args>'`.

```bash
# list every tool + its inputs:
scripts/klipsy.sh tools

# examples:
scripts/klipsy.sh generate_image       '{"prompt":"vintage travel poster of Kraków"}'
scripts/klipsy.sh generate_coloring_book '{"theme":"cute dinosaurs","pages":6,"age":"kids"}'
scripts/klipsy.sh generate_tshirt_design '{"prompt":"retro mountain sunset","style":"vintage","text":"Adventure Awaits"}'
scripts/klipsy.sh generate_storybook    '{"idea":"a shy fox who learns to make friends","pages":8,"language":"English"}'
scripts/klipsy.sh generate_ad           '{"product":"cold brew coffee, 30% off","angle":"bold-sale","headline":"Mornings, upgraded","cta":"Shop now"}'
scripts/klipsy.sh generate_carousel     '{"topic":"5 tips for better sleep","slides":5,"style":"minimal"}'
scripts/klipsy.sh restyle_image         '{"image_url":"https://...","style":"anime"}'
scripts/klipsy.sh restore_photo         '{"image_url":"https://...","colorize":true}'
scripts/klipsy.sh generate_meme         '{"mode":"sticker","prompt":"a happy avocado","cutout":true}'
scripts/klipsy.sh upscale_image         '{"image_url":"https://..."}'
scripts/klipsy.sh remove_background     '{"image_url":"https://..."}'
```

Available tools: `generate_image`, `generate_video`, `generate_speech`, `generate_talking_head`, `generate_music`, `generate_3d`, `upscale_image`, `remove_background`, `generate_coloring_book`, `generate_tshirt_design`, `generate_storybook`, `generate_ad`, `restyle_image`, `restore_photo`, `generate_meme`, `generate_carousel`, `list_models`.

Run `scripts/klipsy.sh tools` to get the exact input schema for any of them before calling.

## Notes
- Credits are the user's real Klipsy balance — confirm before generating large batches (e.g. a 24-page book).
- Long jobs (video, big books) may return a "still rendering" message — do NOT retry; the result lands in the user's Klipsy library automatically. Retrying double-charges.
- The user can browse all results at https://app.klipsy.ai.
