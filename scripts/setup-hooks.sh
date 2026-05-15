#!/bin/sh
# Installs the finalize-resume pre-push hook in the current project.
# Run from the project root: bash ~/.claude/skills/finalize-resume/scripts/setup-hooks.sh

HOOK_DIR=".git/hooks"
HOOK_FILE="$HOOK_DIR/pre-push"
SKILL_DIR="$(dirname "$0")"

if [ ! -d "$HOOK_DIR" ]; then
  echo "Error: .git/hooks not found. Run this from the root of a git repository."
  exit 1
fi

cp "$SKILL_DIR/pre-push.sh" "$HOOK_FILE"
chmod +x "$HOOK_FILE"
echo "pre-push hook installed at $HOOK_FILE"
