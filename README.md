# Agent Video Creator

用 Remotion 自动生成 AI Agent / MCP / Skills 工程架构短视频，支持两种模式：

- `reference`：读取本地视频，分析镜头、构图、字幕和节奏，再用原创素材重建相似表达。
- `template`：填写 JSON 内容模板，批量生成统一风格的视频。

## 安装

将本目录复制到 Codex skills 目录：

```bash
cp -R agent-video-creator ~/.codex/skills/agent-video-creator
```

在 Remotion 项目中安装依赖：

```bash
npm install remotion @remotion/cli @remotion/renderer react react-dom
```

## 本地视频翻版

```bash
./scripts/analyze_reference.sh /absolute/path/reference.mp4 work/reference-analysis
```

然后向 Codex 提供参考视频路径、替换主题和文案要求：

```text
使用 agent-video-creator 的 reference 模式。
参考视频：/absolute/path/reference.mp4
保留镜头节奏和视觉语言，重新制作“AI Agent 工程目录架构”。
文案自然口语化，不要使用模板化 AI 表达。
```

## 模板模式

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

视频时长应根据 TTS 音频和场景数量动态计算，不要硬编码为固定秒数。

## 渲染

```bash
./scripts/render_video.sh src/index.tsx ../../outputs/agent-video.mp4
```

如果不希望使用本机 Chrome，可让 Remotion 下载匹配的 Headless Shell；如果网络受限，设置 `CHROME_BIN` 指向已安装的 Chrome/Chromium。

## 配音与字幕

skill 不内置第三方 API Key。可以接入本地 TTS、企业内部 TTS 或用户提供的音频。字幕应从最终旁白文本生成，并与音频时间轴对齐。背景音乐需使用有明确授权的素材。

## 版权与合规边界

本项目是视频生成工具，不授予任何第三方视频、字体、音乐、图片或声音的使用权。

- 只分析你拥有、获授权或明确允许处理的本地视频。
- 可以借鉴抽象的镜头语言、信息结构和交互模式；不要复制原视频的画面、字幕逐字稿、配音、音乐、Logo 或独特素材。
- “AI 润色”不应改变事实、冒充原作者或掩盖素材来源。
- 上传到 GitHub 前移除 API Key、客户数据、私人路径和未授权媒体。
- Remotion 是开源视频框架；发布时应遵守当前版本的 Remotion 许可和依赖许可。商业使用、字体、TTS、音乐和源视频的许可需要分别确认。

这不是法律意见。涉及商业广告、品牌模仿、人物声音克隆或大规模发布时，应让版权律师审阅具体素材和成片。
