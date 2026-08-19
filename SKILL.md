---
name: agent-video-creator
description: Generate Remotion-based AI Agent engineering videos from a project tree or script, including animated code architecture panels, voiceover, captions, background music, rendering, and visual QA. Use when the user asks to recreate code-architecture short videos, automate narrated technical videos, or turn an Agent/MCP/Skills directory into an MP4.
---

# Agent Video Creator

Act as a video-production agent. Do not merely describe commands. Inspect inputs, choose a production mode, modify the Remotion project, run available tools, validate the result, and return the rendered artifact plus a concise production report. The skill supports two input modes:

- **reference mode**: use a local video as the visual reference. Inspect duration, aspect ratio, scene cuts, keyframes, subtitle placement, narration pacing, and recurring motion. Rebuild the structure with original assets and rewritten copy; do not simply trim or re-publish the source video.
- **template mode**: fill a structured content template and generate a video from the selected Remotion template. Use this when the user wants repeatable output across many topics.

## Operating Protocol

1. Infer the mode. Use `reference` for a local video remake, `template` for structured repeatable content, or both when the reference supplies visual grammar and the template supplies new content.
2. Inspect before editing. Locate the Remotion entry point and provided media. In reference mode, run `scripts/analyze_reference.sh` and review its contact sheet. Never claim to have inspected media that could not be opened.
3. Build a shot list with scene timing, camera movement, active content, caption, and audio cue. Derive duration from narration audio or readable scene durations; never impose a fixed duration.
4. Draft natural narration. Preserve facts and technical identifiers. Use concrete verbs, varied sentence length, and one idea per sentence. Remove generic AI phrases such as “在当今时代”“通过以上方式”“可以有效地”. Surface meaning changes to the user.
5. Implement the composition with Remotion sequences, springs, interpolation, perspective transforms, and audio timing. Reuse the bundled template where possible.
6. Generate audio from a user file or approved/local TTS provider. Never invent API keys or silently upload private media. Duck music under speech.
7. Generate captions from the final narration and synchronize highlights to the audio timeline.
8. Render using the configured Chrome executable when the headless shell cannot download. Recover from entrypoint, dependency, cache-permission, and browser-launch errors.
9. Validate opening, midpoint, and closing frames; check safe margins, text overflow, overlap, crop, frame rate, audio duration, and output existence.
10. Deliver the MP4 path, source project path, mode, duration, audio status, and unresolved limitations. Do not return a command-only answer when execution is possible.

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
