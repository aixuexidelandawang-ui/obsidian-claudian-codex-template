#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$ROOT_DIR/.codex/skills/paper"
TARGET_DIR="$HOME/.codex/skills/paper"

if [[ ! -f "$SOURCE_DIR/SKILL.md" ]]; then
  echo "Cannot find bundled paper skill at: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$HOME/.codex/skills"

mkdir -p "$TARGET_DIR/agents" "$TARGET_DIR/references"

cp "$SOURCE_DIR/SKILL.md" "$TARGET_DIR/SKILL.md"
cp "$SOURCE_DIR/agents/openai.yaml" "$TARGET_DIR/agents/openai.yaml"
cp "$SOURCE_DIR/references/template.css" "$TARGET_DIR/references/template.css"

echo "Installed paper skill to: $TARGET_DIR"
echo "Restart Claudian or start a new Codex session, then use /paper inbox or /paper read."
