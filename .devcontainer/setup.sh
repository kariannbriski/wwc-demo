#!/usr/bin/env bash
# Runs once when the Codespace is first created (postCreateCommand).
# Installs Claude Code, Python deps, and stages the skills so the agent
# loads them automatically.

set -e

echo "==> Installing Claude Code CLI"
sudo npm install -g @anthropic-ai/claude-code

echo "==> Installing Python deps"
pip install --no-cache-dir -r requirements.txt

echo "==> Staging skills into ~/.claude/skills"
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/

echo ""
echo "════════════════════════════════════════════════════"
echo " Setup complete. Open a terminal and try:"
echo ""
echo "   export NVIDIA_API_KEY=nvapi-..."
echo "   claude"
echo ""
echo " Then paste the prompt from README.md."
echo "════════════════════════════════════════════════════"
