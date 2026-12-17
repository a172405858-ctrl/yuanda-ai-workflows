# 03 · Freefall Open-Source macOS Computer Use + Dual-Engine MCP Playbook

> **Companion Video:** [YouTube Shorts (EN)](https://youtube.com/shorts/tpemMvLfTGs) · [X Post](https://x.com/TatsuuuDa/status/2133475440123920676) · [Bilibili (CN)](https://www.bilibili.com/video/BV1nemozAEhG/)  
> **Upstream Open-Source Repo:** [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) (MIT License, 100% Free)  
> **Supported OS:** macOS (Apple Silicon & Intel)

---

## Why Freefall + Dual-Engine MCP?

1. **Free, Open-Source, Model-Agnostic**: No $100+/mo subscription lock-in. Use Gemini, Claude, OpenRouter, local Ollama — or reuse your existing **ChatGPT Plus/Pro plan ($0 extra API cost)** via `codex login`.
2. **Native MCP Server**: Plugs directly into **Antigravity, Claude Code, Codex, or Cursor**. Your main coding/reasoning agent stays the brain; Freefall acts as real eyes and hands on macOS.
3. **Safety Guardrails Built In**:
   - **Dry-run mode** previews actions without clicking
   - **Background mode** uses macOS Accessibility without hijacking your cursor
   - Confirmation prompts before risky actions (sending messages, deleting files, payments)
   - **Double-tap `Esc`** emergency stop in under 1 second
4. **100% Local Voice Control**: Built-in `whisper:turbo` runs offline on Apple Silicon with zero cloud audio upload.

---

## 3-Minute Setup

### Step 1 — Install Freefall App & CLI

```bash
curl -fsSL https://raw.githubusercontent.com/walidboulanouar/freefall/main/install.sh | bash
```

Or run the guided helper script in this folder:

```bash
chmod +x install-freefall-macos.sh && ./install-freefall-macos.sh
```

### Step 2 — Grant 3 macOS Permissions

Open **System Settings → Privacy & Security** and enable **Freefall** in:

- [ ] **Screen Recording** (so it can see windows)
- [ ] **Accessibility** (so it can inspect UI trees & click in background)
- [ ] **Input Monitoring** (for global hotkeys & double-`Esc` emergency stop)

### Step 3 — Pick Your Model Route

- **Option A (Recommended · $0 Extra API Fees — Reuse ChatGPT Plan):**
  ```bash
  npm i -g @openai/codex
  codex login
  ```
  Then open **Freefall Settings → Models → ChatGPT plan**.

- **Option B (BYO API Key — Stored in macOS Keychain):**
  Open **Freefall Settings → Models → Other providers** and paste your Gemini, Claude, OpenAI, or OpenRouter API key.

- **Option C (100% Local / Offline):**
  Install [Ollama](https://ollama.com), pull a vision-capable model, and select **Fully local** in Freefall.

### Step 4 — Optional: Install Offline Whisper Voice

```bash
freefall speech-model install whisper:turbo
```

Add to `~/.config/freefall/config.toml`:

```toml
stt = "whisper:turbo"
# Set to "en" for English, "zh" for Chinese, or omit for auto-detect
stt_language = "en"
```

---

## Plug Into Any MCP Agent (Copy-Paste)

Replace `YOUR_USERNAME` with your macOS username (`whoami`) and paste into your agent's MCP config file:

- **Antigravity**: `~/.gemini/config/mcp_config.json`
- **Cursor**: `~/.cursor/mcp.json`
- **Claude Code**: `~/.claude.json` (or `claude mcp add freefall -- ~/.local/bin/freefall mcp`)
- **Codex**: `~/.codex/config.toml`

```json
{
  "mcpServers": {
    "freefall": {
      "command": "/Users/YOUR_USERNAME/.local/bin/freefall",
      "args": ["mcp"]
    },
    "chrome-devtools": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest"]
    }
  }
}
```

> If your network requires a local proxy, add `"env": { "HTTP_PROXY": "http://127.0.0.1:7897", "HTTPS_PROXY": "http://127.0.0.1:7897" }` inside the server object.

---

## The Dual-Engine Architecture (Key Production Lesson)

Do **not** force a vision-based desktop driver to do heavy browser work. Split responsibilities:

| Task Type | Engine to Use | Why |
| :--- | :--- | :--- |
| **Web apps, multi-tab publishing, file uploads, DOM forms, web debugging** | **`chrome-devtools` MCP** | Direct DOM/a11y access, silent background file uploads (`upload_file`), 10× faster, zero cursor conflict. |
| **Native macOS desktop apps (Finder, CapCut/Jianying, WeChat desktop, system UI, full-screen visual QA)** | **`freefall` MCP** | Sees native macOS Accessibility tree & screen frames that browser tools cannot touch. |
| **Deterministic local work (file ops, FFmpeg, git, builds)** | **Local CLI / Scripts** | Fastest, zero token overhead, repeatable. |

### Pitfalls to Avoid

- **Native macOS File Pickers (`NSOpenPanel`)**: Freefall's `Background` mode often struggles with system file-chooser popups triggered by browsers. For browser uploads, always use `chrome-devtools` `upload_file` directly on the file input (stage files in `$TMPDIR` if sandboxed).
- **Human-in-the-Loop Safety Line**: Always stop and hand control back to the user for passwords, 2FA/SMS codes, CAPTCHAs, payments, irreversible deletes, or unapproved public posts.

---

## 30-Second Verification Checklist

- [ ] Freefall menu bar icon shows **Listening** (online)
- [ ] Prompt your AI agent: `Call freefall_observe and describe what's on my screen`
- [ ] Verify it returns live screen state without stealing your mouse
- [ ] Test **double-tap `Esc`** to confirm instant emergency stop
