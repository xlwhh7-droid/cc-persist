---
name: save
description: Session wrap-up — persist context for next session. Updates heartbeat, saves handoff if needed, updates task board. Use when ending a Claude Code session. Trigger words: "save", "wrap up", "done for now", "signing off", "that's it".
user-invocable: true
argument-hint: "[--quick only update heartbeat] [--notes include session notes]"
effort: medium
---

# /save — Session Wrap-up

## Purpose

Persist your current context so the next session can pick up seamlessly.

## Flow

### Step 1: Update Heartbeat

Update `.cc-persist/heartbeat.md` with:

```markdown
# Heartbeat

> Updated: [ISO timestamp]

## Focus
- [What you're currently working on, 1-2 lines]

## Status
- [Key status: what's done, what's pending]

## Watch
- [Top 1-3 things to be careful about next session]
```

**Constraint**: Keep it under 10 lines. This is a snapshot, not a report.

### Step 2: Update Task Board

Update `.cc-persist/board.md`:
- Mark completed tasks as done
- Add any new tasks discovered during the session
- Reorder by priority if needed

### Step 3: Write Session Notes (if --notes)

If significant work was done, write a note to `.cc-persist/notes/YYYY-MM-DD-[topic].md`:
- Key decisions and reasoning
- Problems encountered and solutions
- Anything the next session should know

### Step 4: Clean Up Handoff

If a handoff existed and was fully addressed, delete it:
```
Delete .cc-persist/handoff.md
```

### Step 5: Confirm

```
**Session saved.**
- Heartbeat updated: [focus summary]
- Board: [X tasks done, Y remaining]
- Notes: [written/skipped]
- Next session: run /boot to restore.
```

## --quick Mode

Only Step 1 (heartbeat update). For quick exits.
