#!/usr/bin/env bash
set -euo pipefail

# ═══════════════════════════════════════════════════════════
# Check Delegate Tools — verifies which AI coding tools are installed
# Reference: .scale/delegate-tools.json
# ═══════════════════════════════════════════════════════════

echo "=== Delegate Tools Check ==="
echo "Verifying 2 AI coding tool(s) for delegation..."
echo ""

MISSING=0

  printf "  %-20s " "Claude Code"
  if claude --version >/dev/null 2>&1; then
    printf "✓ installed\n"
  else
    printf "✗ missing  (install: npm install -g @anthropic-ai/claude-code)\n"
    MISSING=$((MISSING + 1))
  fi

  printf "  %-20s " "Codex CLI"
  if codex --version >/dev/null 2>&1; then
    printf "✓ installed\n"
  else
    printf "✗ missing  (install: npm i -g @openai/codex)\n"
    MISSING=$((MISSING + 1))
  fi

echo ""
if [ "$MISSING" -gt 0 ]; then
  echo "[FAIL] $MISSING tool(s) missing — install them before delegating tasks"
  exit 1
fi

echo "[OK] All 2 delegate tool(s) are installed and ready"
exit 0
