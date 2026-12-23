# Yuanda AI Workflows & MCP Playbooks

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Platform: macOS](https://img.shields.io/badge/Platform-macOS-black.svg)](#playbooks)
[![MCP Ready](https://img.shields.io/badge/Protocol-MCP-blue.svg)](#playbooks)

Production-tested **AI Agent workflows, copy-paste MCP configs, and automation playbooks** featured on **Yuanda AI (源达AI)** — built for **Antigravity, Claude Code, Codex, Cursor, and Windsurf**.

> **Zero lock-in, zero fluff:** Every folder contains real, runnable configs and sanitized checklists verified on a live machine.

---

## Playbooks

| # | Playbook | What You Get | Quick Link |
| :-: | :--- | :--- | :--- |
| **06** | **Budget ISP / Static Residential Network Notes (Geo-Testing & QA)** | Practical tier checklist (shared vs. dedicated, bandwidth caps, `.env` safety) for localization testing & storefront QA, plus **Proxy-Cheap** reference (with affiliate disclosure). | [Open Notes](./06-isp-network-testing-notes/README.md) |
| **05** | **Dec 2026 Top 5 AI Video Flagships Showdown** | Verified matrix comparing **PixVerse V7** (60s 2K), **HappyWan** (70 refs), **Kling 4.5** (18+ lang lip-sync), **Meta Muse Video 2** (chat editing), and **FLUX 3.1 Video** (4K commercials) + multi-shot cinema prompts. | [Open Playbook](./05-dec2026-ai-video-showdown/README.md) |
| **04** | **Diffusers.js Offline Browser AI Studio (WebGPU)** | Run **FLUX.3 Klein, Qwen-Image 2.1, Wan 2.1, Kandinsky 4× SR & ACE-Step 1.5** locally in Chrome with $0 API fees and 100% privacy + ready-to-run HTML WebGPU starter. | [Open Playbook](./04-diffusers-js-browser-studio/README.md) · [`index.html`](./04-diffusers-js-browser-studio/index.html) |
| **03** | **Freefall Open-Source macOS Computer Use + Dual-Engine MCP** | Free MIT alternative to $100+/mo Sky. Reuse your ChatGPT plan ($0 API), plug into any MCP agent, dual-engine split (`chrome-devtools` for web + `freefall` for native Mac apps), double-Esc 1s stop, local Whisper voice. | [Open Playbook](./03-freefall-macos-mcp/README.md) · [中文版](./03-freefall-macos-mcp/README.zh-CN.md) · [`mcp_config.json`](./03-freefall-macos-mcp/mcp_config.json) |
| **02** | **Self-Healing Web Dev with Chrome DevTools MCP** | Force AI coding agents to open a real browser, click buttons, inspect Console/Network errors, fix bugs, and visually verify screenshots before claiming "done". | [Open Playbook](./02-chrome-devtools-mcp-self-healing/README.md) · [`mcp_config.json`](./02-chrome-devtools-mcp-self-healing/mcp_config.json) |
| **01** | **Multi-Agent Long-Form Writing Pipeline** | Clean 4-role separation (Writer, Independent Critic, Git Final Store, Browser Operator) with anti-hallucination guardrails and mobile remote triggers. | [Open Playbook](./01-multi-agent-novel-pipeline/README.md) |

---

## Quick Start (Featured: Episode 03 — Freefall MCP)

```bash
# 1. Install Freefall (macOS, MIT open-source)
curl -fsSL https://raw.githubusercontent.com/walidboulanouar/freefall/main/install.sh | bash

# 2. Optional: reuse your existing ChatGPT Plus/Pro plan ($0 extra API fees)
npm i -g @openai/codex && codex login
```

Then copy [`03-freefall-macos-mcp/mcp_config.json`](./03-freefall-macos-mcp/mcp_config.json) into your AI client's MCP config (Antigravity, Claude Code, Codex, or Cursor) and ask your agent:

```text
Call freefall_observe and tell me what's currently on my screen.
```

Full step-by-step setup, macOS permissions, local Whisper voice, and dual-engine rules:
👉 **[03-freefall-macos-mcp/README.md](./03-freefall-macos-mcp/README.md)**

---

## Follow & Mirrors

- **YouTube**: [Watch Episode 03 Short (Freefall MCP)](https://youtube.com/shorts/tpemMvLfTGs)
- **X (Twitter)**: [@TatsuuuDa](https://x.com/TatsuuuDa)
- **Bilibili**: [Watch Episode 03 (CN)](https://www.bilibili.com/video/BV1nemozAEhG/)
- **Chinese PDF Manuals & 4K Wallpapers (夸克网盘完整中文包)**: https://pan.quark.cn/s/9f72f9e91a5e

---

## Upstream Credits

- [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) — Open-source macOS computer-use app & MCP server (MIT)
- [ChromeDevTools/chrome-devtools-mcp](https://github.com/ChromeDevTools/chrome-devtools-mcp) — Official Chrome DevTools MCP server

## License

MIT — feel free to fork, star, and adapt for your own AI agent setup.
