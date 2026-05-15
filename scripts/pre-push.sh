#!/bin/sh
# Pre-push hook for finalize-resume skill.
# Reminds the user to run /finalize-resume before pushing and blocks until confirmed.

echo ""
echo "┌─────────────────────────────────────────────────────┐"
echo "│  finalize-resume: session resume required           │"
echo "│                                                     │"
echo "│  Run /finalize-resume in Claude before pushing.    │"
echo "│  Press Enter to confirm it's done, Ctrl+C to abort.│"
echo "└─────────────────────────────────────────────────────┘"
echo ""
read -r _
