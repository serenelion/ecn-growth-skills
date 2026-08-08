#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-}"

if [ -z "$TARGET" ]; then
  echo "Usage: './install.sh' <path-to-skills-dir>"
  echo "  Claude Code default: ~/.claude/skills"
  echo "  Cursor default:      ~/.cursor/skills"
  echo "  Example: ./install.sh ~/.claude/skills"
  exit 1
fi

mkdir -p "$TARGET"
cp -R skills/* "$TARGET/"

COUNT=$(ls -1 skills/ | wc -l | tr -d ' ')
echo "Installed $COUNT skills to $TARGET"

echo "Skills installed:"
ls -1 "$TARGET"

echo "Next: connect your AI to https://www.earthcare.network/mcp/ and say 'use the onboarding-with-earth-care-network skill'"
