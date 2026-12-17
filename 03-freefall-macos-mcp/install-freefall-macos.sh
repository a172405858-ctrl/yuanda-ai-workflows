#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing Freefall (MIT Open-Source macOS Computer Use)..."
curl -fsSL https://raw.githubusercontent.com/walidboulanouar/freefall/main/install.sh | bash

FREEFALL_BIN="$HOME/.local/bin/freefall"
echo ""
echo "==> Done! Detected binary path: ${FREEFALL_BIN}"
echo ""
echo "Next steps:"
echo "  1. Open System Settings -> Privacy & Security and enable Freefall for:"
echo "     - Screen Recording"
echo "     - Accessibility"
echo "     - Input Monitoring (for double-Esc emergency stop)"
echo "  2. Optional ($0 API via ChatGPT plan): npm i -g @openai/codex && codex login"
echo "  3. Optional (offline Whisper voice):   ${FREEFALL_BIN} speech-model install whisper:turbo"
echo "  4. Paste this MCP block into Antigravity / Cursor / Claude Code:"
cat <<EOF

{
  "mcpServers": {
    "freefall": {
      "command": "${FREEFALL_BIN}",
      "args": ["mcp"]
    }
  }
}
EOF
