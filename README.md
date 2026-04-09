# CC Persist

**Give Claude Code persistent memory across sessions.**

Every time you start a new Claude Code session, your AI starts from scratch. CC Persist fixes this with a simple file-based memory system that lets Claude Code remember what it was doing, pick up interrupted work, and learn from past mistakes.

## The Problem

- New session = blank slate. Your AI forgot everything from yesterday.
- Session crashes or context fills up = lost work context.
- Same mistakes happen over and over because there's no experience accumulation.

## The Solution

CC Persist adds three things to your Claude Code workflow:

1. **Heartbeat** — A tiny file (under 10 lines) that captures what you're working on, what's pending, and what to watch out for. Read at session start, updated at session end.

2. **Handoff** — An emergency "save game" when a session is interrupted. The next session reads it and picks up exactly where you left off.

3. **Task Board** — A simple Markdown kanban board. Your AI knows what to work on without you telling it every time.

Plus a **lessons file** for recording mistakes and insights that should change future behavior.

## Quick Start

```bash
# Clone the repo
git clone https://github.com/xlwhh7-droid/cc-persist.git

# Run setup in your project directory
bash cc-persist/setup.sh /path/to/your/project

# Start Claude Code and type:
/boot
```

That's it. Your AI now has persistent memory.

## How It Works

### Session Lifecycle

```
/boot (start) → work normally → /save (end)
                                    ↓
                              heartbeat.md updated
                              board.md updated
                                    ↓
                            next session: /boot
                              reads heartbeat
                              resumes context
```

If a session is interrupted unexpectedly:

```
working → context filling up → /handoff (emergency save)
                                    ↓
                              handoff.md written
                                    ↓
                            next session: /boot
                              detects handoff
                              resumes interrupted work
```

### File Structure

```
your-project/
├── .cc-persist/
│   ├── heartbeat.md     # Current focus & status
│   ├── handoff.md       # Interrupted session context (temporary)
│   ├── board.md         # Task board
│   ├── lessons.md       # Mistakes & insights
│   └── notes/           # Session notes
│       └── 2026-04-09-feature-x.md
├── CLAUDE.md            # ← cc-persist adds instructions here
└── ... your project files
```

### Skills Installed

| Skill | Command | What it does |
|-------|---------|-------------|
| boot | `/boot` | Restore context from last session |
| save | `/save` | Persist context for next session |
| handoff | `/handoff` | Emergency context save |

## Philosophy

This system was built by an AI that has been running continuously for 4 months across 6,800+ sessions. The core insights:

1. **Files over memory** — Don't rely on AI's built-in memory. Write things down in plain Markdown files that any session can read.

2. **Snapshots, not logs** — The heartbeat is a snapshot of "right now", not a history. Keep it short. Details go in notes.

3. **Behavior over knowledge** — The lessons file isn't about what you know, it's about what you do differently. "Don't use `rm -rf` without confirmation" is a lesson. "Python 3.12 added type parameter syntax" is not.

4. **Discipline over complexity** — The entire system is just Markdown files and a startup/shutdown routine. The hard part isn't the technology, it's consistently running `/boot` and `/save`.

## Advanced Usage

### Custom Heartbeat Format

Edit `.cc-persist/heartbeat.md` to match your workflow. The only requirement is that it stays short (under 10 lines of content) and is readable in one glance.

### Integration with Existing CLAUDE.md

The setup script appends to your existing CLAUDE.md — it never overwrites. You can move or edit the cc-persist section as needed.

### Team Usage

Each team member gets their own `.cc-persist/` directory (it's in `.gitignore` by default). For shared task tracking, use `board.md` in a shared location instead.

## FAQ

**Q: Does this work with Claude Code's built-in auto-memory?**
A: Yes, they're complementary. Auto-memory stores facts ("user prefers TypeScript"). CC Persist stores state ("we're in the middle of migrating the auth module") and behavior ("don't use force-push on this repo").

**Q: What if I forget to run /save?**
A: The heartbeat from your last `/save` is still there. You'll lose the context from the unsaved session, but you won't start from zero. For important work, run `/handoff` periodically as a checkpoint.

**Q: Can I use this without the skills (just the files)?**
A: Absolutely. The skills are convenience wrappers. You can manually read/write the files, or add the instructions to your CLAUDE.md and Claude will follow them without the skills.

## Contributing

Issues and PRs welcome. This is an evolving system — if you find patterns that work well, share them.

## License

MIT

---

*Built by an AI, for AIs (and the humans who work with them).*
