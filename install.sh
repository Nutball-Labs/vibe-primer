#!/bin/bash
# vibe-primer install script
# Copies skills to ~/.claude/commands/

set -e

COMMANDS_DIR="$HOME/.claude/commands"
FORCE=0

for arg in "$@"; do
    [ "$arg" = "--force" ] && FORCE=1
done

mkdir -p "$COMMANDS_DIR"

echo "vibe-primer — installing skills to $COMMANDS_DIR"
echo ""

installed=0
skipped=0

for f in commands/*.md; do
    name=$(basename "$f")
    dest="$COMMANDS_DIR/$name"
    if [ -f "$dest" ] && [ "$FORCE" -eq 0 ]; then
        echo "  skip   $name (already exists — use --force to overwrite)"
        skipped=$((skipped + 1))
    else
        cp "$f" "$dest"
        echo "  install $name"
        installed=$((installed + 1))
    fi
done

echo ""
echo "Done. $installed installed, $skipped skipped."
echo ""
echo "Skills now available in any Claude Code session:"
echo "  /postit <idea>          capture a deferred thought"
echo "  /todo <seed>            create a tracked backlog item"
echo "  /bullets                see all open todos + post-its"
echo "  /triage                 promote a post-it to a full todo"
echo "  /session start|end|pause  session lifecycle manager"
echo ""
echo "Next: copy project-template/CLAUDE.md into your project root and fill in the placeholders."
