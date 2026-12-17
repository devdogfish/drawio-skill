#!/usr/bin/env bash
# Install the drawio-design skill for Claude Code and the drawio-view command. No GitHub sign-in needed.
set -euo pipefail
REPO="https://github.com/devdogfish/drawio-skill"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
git clone -q --depth 1 "$REPO" "$TMP/repo"
mkdir -p "$HOME/.claude/skills" "$HOME/.local/bin"
rm -rf "$HOME/.claude/skills/drawio-design"
cp -R "$TMP/repo/skills/drawio-design" "$HOME/.claude/skills/"
install -m 755 "$TMP/repo/tools/drawio-view" "$HOME/.local/bin/drawio-view"
echo "Installed: ~/.claude/skills/drawio-design and ~/.local/bin/drawio-view"
command -v drawio >/dev/null || [ -d "/Applications/draw.io.app" ] || echo "Note: install the draw.io desktop app for exports (brew install --cask drawio)."
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) echo "Note: add ~/.local/bin to your PATH.";; esac
