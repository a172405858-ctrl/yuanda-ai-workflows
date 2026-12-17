# 02 · Self-Healing Web Dev with Chrome DevTools MCP

> **Companion Video:** [X Demo](https://x.com/TatsuuuDa/status/2133360599019278580) · [Bilibili (CN)](https://www.bilibili.com/video/BV1w3mdzFEVc/)  
> **Compatible Agents:** Antigravity, Cursor, Claude Code, Windsurf, Codex

Stop accepting "it should work" from AI coding agents. Attach **`chrome-devtools-mcp`** and enforce a closed-loop **build → click → inspect Console/Network → patch → screenshot** rule before any frontend task is marked done.

---

## 1. MCP Configuration

Add to your MCP config file (or enable the built-in **Chrome DevTools** plugin in Antigravity):

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest"]
    }
  }
}
```

---

## 2. Drop-In Project Rule (Copy-Paste)

Paste this into your project rules (`GEMINI.md`, `.cursorrules`, or `CLAUDE.md`):

```markdown
## Delivery Rule: Verify in Real Browser Before Claiming Done
After creating or modifying any web page or frontend interaction, never claim completion from static code alone. Complete this closed loop via `chrome-devtools` MCP:
1. Launch local dev server and open the target URL in an isolated browser tab; resize to target viewports (e.g., mobile 390×844 and desktop 1440×900).
2. Run `take_snapshot` to inspect interactive elements; actually click core buttons and submit edge-case inputs (thousands commas, empty values, long strings).
3. Run `list_console_messages` and `list_network_requests` to catch runtime errors and failed API calls.
4. If any Console error, `NaN`, blank screen, overflow, or logic bug appears: fix the code → reload → re-test until 0 errors remain.
5. Capture a final `take_screenshot` to visually confirm layout readability (especially at 390px mobile width), then report changes + verification evidence.
```

---

## 3. Zero-Error QA Checklist

- [ ] Isolated test tab (does not disturb personal tabs)
- [ ] Real DOM clicks & edge-case inputs exercised
- [ ] `0` Console errors & `0` failed network requests
- [ ] Clean layout at `390px` mobile width (no clipped text or overlap)
- [ ] Final screenshot visually inspected before sign-off
