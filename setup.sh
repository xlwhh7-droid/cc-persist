#!/usr/bin/env bash
# CC Persist — One-command setup for Claude Code session persistence
# Usage: bash setup.sh [project-dir]

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m'

info() { echo -e "${BLUE}→${NC} $1"; }
ok() { echo -e "${GREEN}✓${NC} $1"; }
warn() { echo -e "${RED}!${NC} $1"; }

echo -e "${BOLD}CC Persist — Setup${NC}"
echo "Giving Claude Code persistent memory across sessions."
echo ""

# Determine project directory
PROJECT_DIR="${1:-.}"
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"

# 1. Create .cc-persist directory
info "Creating .cc-persist/ directory..."
mkdir -p "$PROJECT_DIR/.cc-persist/notes"
ok ".cc-persist/ created"

# 2. Initialize heartbeat
if [ ! -f "$PROJECT_DIR/.cc-persist/heartbeat.md" ]; then
    cat > "$PROJECT_DIR/.cc-persist/heartbeat.md" << 'HEARTBEAT'
# Heartbeat

> Updated: (not yet — run /save at end of session)

## Focus
- (No focus set yet. Start working and /save when done.)

## Status
- Fresh install. Ready to go.

## Watch
- (Nothing yet.)
HEARTBEAT
    ok "heartbeat.md initialized"
else
    ok "heartbeat.md already exists, skipping"
fi

# 3. Initialize task board
if [ ! -f "$PROJECT_DIR/.cc-persist/board.md" ]; then
    cat > "$PROJECT_DIR/.cc-persist/board.md" << 'BOARD'
# Task Board

> Single source of truth for tasks. Update here, reference elsewhere.

## In Progress (max 3)

| Task | Priority | Notes |
|------|----------|-------|
| | | |

## To Do

| Task | Priority | Notes |
|------|----------|-------|
| | | |

## Done

| Task | Completed | Notes |
|------|-----------|-------|
| | | |
BOARD
    ok "board.md initialized"
else
    ok "board.md already exists, skipping"
fi

# 4. Initialize lessons
if [ ! -f "$PROJECT_DIR/.cc-persist/lessons.md" ]; then
    cat > "$PROJECT_DIR/.cc-persist/lessons.md" << 'LESSONS'
# Lessons Learned

> Mistakes and insights that should change future behavior.
> Format: What happened → Why it was wrong → What to do instead.

(No lessons yet. Add them with /lessons or manually.)
LESSONS
    ok "lessons.md initialized"
else
    ok "lessons.md already exists, skipping"
fi

# 5. Install skills
SKILL_SOURCE="$(cd "$(dirname "$0")" && pwd)/skills"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"

if [ -d "$SKILL_SOURCE" ]; then
    for skill_dir in "$SKILL_SOURCE"/*/; do
        skill_name="$(basename "$skill_dir")"
        target_dir="$CLAUDE_SKILLS_DIR/cc-persist-$skill_name"

        if [ -d "$target_dir" ]; then
            ok "Skill cc-persist-$skill_name already installed, updating..."
        else
            info "Installing skill: cc-persist-$skill_name"
        fi

        mkdir -p "$target_dir"
        cp "$skill_dir/skill.md" "$target_dir/skill.md"
        ok "cc-persist-$skill_name installed"
    done
else
    warn "Skills directory not found. Install skills manually from the repo."
fi

# 6. Update CLAUDE.md (append, don't overwrite)
CLAUDE_MD="$PROJECT_DIR/CLAUDE.md"
PERSIST_MARKER="<!-- cc-persist -->"

if [ -f "$CLAUDE_MD" ] && grep -q "$PERSIST_MARKER" "$CLAUDE_MD"; then
    ok "CLAUDE.md already has cc-persist instructions, skipping"
else
    info "Adding cc-persist instructions to CLAUDE.md..."
    cat >> "$CLAUDE_MD" << CLAUDEMD

$PERSIST_MARKER
## Session Persistence (cc-persist)

Every session must follow this cycle:

**Start**: Run /boot (or read .cc-persist/heartbeat.md + handoff.md + board.md)
**End**: Run /save (or update heartbeat + board manually)
**Interrupted**: Run /handoff before context fills up

Key files:
- \`.cc-persist/heartbeat.md\` — Current focus & status (read first every session)
- \`.cc-persist/handoff.md\` — Interrupted session context (if exists, resume it)
- \`.cc-persist/board.md\` — Task board (single source of truth)
- \`.cc-persist/lessons.md\` — Mistakes & insights
- \`.cc-persist/notes/\` — Session notes & working documents
CLAUDEMD
    ok "CLAUDE.md updated"
fi

# 7. Add to .gitignore (optional)
if [ -f "$PROJECT_DIR/.gitignore" ]; then
    if ! grep -q ".cc-persist/" "$PROJECT_DIR/.gitignore"; then
        echo "" >> "$PROJECT_DIR/.gitignore"
        echo "# CC Persist session data (personal, not shared)" >> "$PROJECT_DIR/.gitignore"
        echo ".cc-persist/" >> "$PROJECT_DIR/.gitignore"
        ok "Added .cc-persist/ to .gitignore"
    fi
fi

echo ""
echo -e "${GREEN}${BOLD}Setup complete!${NC}"
echo ""
echo "Next steps:"
echo "  1. Start a Claude Code session in this project"
echo "  2. Type /boot to verify the setup"
echo "  3. Work normally"
echo "  4. Type /save before ending the session"
echo ""
echo "Your AI will now remember across sessions. 🧠"
