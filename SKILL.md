---
name: agent-video-creator
description: Generate Remotion-based AI Agent engineering videos from a project tree or script, including animated code architecture panels, voiceover, captions, background music, rendering, and visual QA. Use when the user asks to recreate code-architecture short videos, automate narrated technical videos, or turn an Agent/MCP/Skills directory into an MP4.
---

# Agent Video Creator

Create a technical video as a deterministic Remotion composition. The skill supports two input modes:

- **reference mode**: use a local video as the visual reference. Inspect duration, aspect ratio, scene cuts, keyframes, subtitle placement, narration pacing, and recurring motion. Rebuild the structure with original assets and rewritten copy; do not simply trim or re-publish the source video.
- **template mode**: fill a structured content template and generate a video from the selected Remotion template. Use this when the user wants repeatable output across many topics.

## Workflow

1. Select `reference` or `template` mode. In reference mode, collect the local video path; in template mode, collect the content data file.
2. Collect the project tree, aspect ratio, language, narration text, and output constraints. Do not force a fixed duration: derive it from TTS audio duration or scene content.
2. Build or copy the Remotion template from `assets/remotion-template`.
3. In reference mode, run `scripts/analyze_reference.sh <video>` to extract metadata, representative frames, and a contact sheet. Build a shot list before coding. Match timing and composition, not source pixels.
4. Convert the content into timed scenes: window entrance, directory expansion, active-row highlight, mini-map sync, explanation card, and closing caption. Allocate scene time from narration word timings or caption lengths.
5. Generate narration only when requested. Prefer a local TTS provider or an existing user audio file; never invent API keys. Save audio under `public/audio/`.
6. Rewrite copy for natural spoken Chinese: use concrete verbs, varied sentence length, and one idea per sentence. Remove generic AI phrases such as “在当今时代”“通过以上方式”“可以有效地”. Preserve technical names and user terminology. Read the script aloud once before TTS.
7. Generate captions from the final narration script. Keep one short sentence per caption and emphasize technical keywords with color.
6. Render with the user's Chrome executable when the Remotion headless shell cannot download. Use `scripts/render_video.sh`.
7. Run a still-frame check at the opening, midpoint, and closing frame. Confirm safe margins, readable text, no overlap, and correct audio/video duration.

## Defaults

- 1280x720 landscape for desktop references; 1080x1920 for vertical social output.
- 30 fps; 6-12 seconds for a teaser unless the user requests a longer explainer.
- Dark navy editor panel, restrained blue glow, colored folders, compact monospace tree, capsule captions.
- Keep important text 48 px from frame edges and captions above platform UI safe zones.

## Template input

Use a JSON file so content can be swapped without changing the composition:

```json
{
  "mode": "template",
  "title": "AI Agent 工程目录",
  "tree": ["AGENTS.md", ".codex/settings", "skills/deploy", "agents/pr-reviewer.md", "hooks", ".mcp.json"],
  "narration": "一个 Agent 项目，目录不要堆在一起。把规则、技能、代理和外部工具分开，后面才好维护。",
  "captionStyle": "capsule-blue",
  "aspect": "landscape"
}
```

For a local-video remake, replace `mode` with `reference` and add `referenceVideo` with an absolute path. Keep the same topic and explanatory intent only when the user requests it; rewrite wording and regenerate visuals.

## Rendering

From the Remotion project directory:

```bash
npm install
npx remotion render src/index.tsx AgentArchitecture ../../outputs/agent-video.mp4 \
  --browser-executable="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --concurrency=1 --gl=swiftshader
```

If webpack cache permissions fail, remove only the project cache or fix ownership, then rerun. If Chrome download fails, use `--browser-executable` with an installed Chrome/Chromium binary.

## Audio

Use Remotion `Audio` for narration and music. Duck music under speech to 10-20% volume. Keep narration peaks below clipping. If no TTS is available, deliver the video without audio and include the narration script as a companion file rather than fabricating speech.

## Resources

- Read `references/timeline.md` for the standard 8-second scene map.
- Use `assets/remotion-template` as the starting composition; modify data and styling rather than hand-writing a new renderer each time.
