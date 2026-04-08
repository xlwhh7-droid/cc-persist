# Project Instructions

<!-- cc-persist -->
## Session Persistence (cc-persist)

Every session must follow this cycle:

**Start**: Run /boot (or read .cc-persist/heartbeat.md + handoff.md + board.md)
**End**: Run /save (or update heartbeat + board manually)
**Interrupted**: Run /handoff before context fills up

Key files:
- `.cc-persist/heartbeat.md` — Current focus & status (read first every session)
- `.cc-persist/handoff.md` — Interrupted session context (if exists, resume it)
- `.cc-persist/board.md` — Task board (single source of truth)
- `.cc-persist/lessons.md` — Mistakes & insights
- `.cc-persist/notes/` — Session notes & working documents

### Behavior Guidelines

- Always read heartbeat before starting work
- If a handoff exists, address it before taking new tasks
- Update the board when tasks change status
- Write lessons when you make a mistake or discover something non-obvious
- Keep heartbeat under 10 lines — it's a snapshot, not a report
