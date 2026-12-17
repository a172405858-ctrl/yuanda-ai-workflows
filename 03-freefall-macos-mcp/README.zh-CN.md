# 03 · Freefall 开源控电脑：一键安装 + 四大智能体 MCP 接入 + 双引擎实战手册

> **配套视频**：[B站中文完整实测](https://www.bilibili.com/video/BV1nemozAEhG/) · [YouTube Shorts 英文版](https://youtube.com/shorts/tpemMvLfTGs) · [X 推文](https://x.com/TatsuuuDa/status/2133475440123920676)  
> **上游开源仓库**：[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)（MIT 协议，完全免费）  
> **适用系统**：macOS（Apple Silicon / Intel 均可）  
> **夸克网盘中文精排 PDF 完整包**：https://pan.quark.cn/s/9f72f9e91a5e

---

## 一、核心优势

1. **免费开源、不锁模型**：支持 Gemini / Claude / OpenRouter / 本地 Ollama，也可通过 `codex login` 直接复用现有 ChatGPT Plus/Pro 套餐（0 额外 API 费）。
2. **原生内置 MCP Server**：一键接入 Antigravity / Claude Code / Codex / Cursor 等任何支持 MCP 的智能体，主 Agent 当大脑规划，Freefall 当「看屏 + 操控」手脚。
3. **安全护栏拉满**：默认 Dry-run 演练模式、Background 后台无障碍不抢鼠标、发消息/删文件/支付前强制弹窗确认、**连按两下 `Esc` 1 秒急停**。
4. **纯本地免费中文语音**：内置 `whisper:turbo`，语音完全留在本地不上传云端。

---

## 二、3 分钟一键安装与权限开通

### 1. 安装 Freefall.app 与 CLI

```bash
curl -fsSL https://raw.githubusercontent.com/walidboulanouar/freefall/main/install.sh | bash
```

### 2. 在 macOS 系统设置授予 3 项权限

打开 **系统设置 → 隐私与安全性**，分别勾选 **Freefall**：

- [ ] **屏幕录制（Screen Recording）**
- [ ] **辅助功能（Accessibility）**
- [ ] **输入监控（Input Monitoring，支持双击 Esc 急停）**

### 3. 选择模型路线（三选一）

- **路线 A（推荐，0 额外 API 费）**：复用现有 ChatGPT 套餐
  ```bash
  npm i -g @openai/codex
  codex login
  ```
  在 Freefall **Settings → Models** 选 **ChatGPT plan** 即可。
- **路线 B（自有 API Key）**：在 **Other providers** 填写 Gemini / Claude / OpenRouter Key（自动存入 macOS 钥匙串，不落明文）。
- **路线 C（纯本地离线）**：安装 Ollama 并拉取视觉模型，选择 **Fully local**。

### 4. 安装免费本地中文语音（可选）

```bash
freefall speech-model install whisper:turbo
```

在 `~/.config/freefall/config.toml` 中加入：

```toml
stt = "whisper:turbo"
stt_language = "zh"
```

---

## 三、四大智能体通用 MCP 配置（直接复制）

将 `YOUR_USERNAME` 替换为你的 macOS 用户名（终端执行 `whoami` 查看），写入 `~/.gemini/config/mcp_config.json` / `~/.cursor/mcp.json` / `~/.claude.json`：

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

---

## 四、双引擎实战铁律（速度与稳定度翻倍）

| 场景 | 首选引擎 | 原因 |
| :--- | :--- | :--- |
| **网页重活**（多平台分发、填表、文件上传、网页 Debug） | **`chrome-devtools` MCP** | 直读网页 DOM + 静默 `upload_file`，1 分钟同步发完多平台，绝不抢鼠标。 |
| **原生桌面软件**（剪映、访达、微信客户端、系统界面复检） | **`freefall` MCP** | 读取原生无障碍树与桌面画面，接管浏览器之外的操控盲区。 |
| **确定性本地操作**（音视频渲染、文件整理、Git） | **本地 CLI / 脚本** | 最快、省 Token、100% 稳定。 |

### 常见避坑

- 网页端上传文件不要用 Freefall Background 模式点系统选文件弹窗（`NSOpenPanel` 易失灵），改走 `chrome-devtools` `upload_file` 100% 稳定。
- 遇到登录密码、短信/扫码、人机验证、付费扣款或未经确认的公开发布，始终人工确认，随时连按两下 `Esc` 急停。

---

## 五、快速验收清单

- [ ] Freefall 菜单栏显示 `Listening`（在线待命）
- [ ] 对你的智能体发送：`调用 freefall_observe 看看我当前屏幕`
- [ ] 确认返回实时画面状态，且连按两下 `Esc` 可瞬间中止任务
