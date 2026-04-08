---
name: boot
description: Session startup — restore context from last session. Reads heartbeat, checks for handoff, loads task board. Use when starting a new Claude Code session. Trigger words: "boot", "start", "wake up", "good morning", "let's go".
user-invocable: true
argument-hint: "[--quick skip handoff check]"
effort: low
---

# /boot — Session Startup

## Purpose

Restore context from your last session so you never start from zero.

## Flow

### Step 1: Read Heartbeat

```
Read .cc-persist/heartbeat.md
```

This tells you: what was the last focus, what's the current status, what to watch out for.

If the file doesn't exist, skip to Step 3 (first run).

### Step 2: Check for Handoff

```
If .cc-persist/handoff.md exists → read it and resume the interrupted work
If not → continue to Step 3
```

A handoff means the last session was interrupted. Pick up where it left off.

### Step 3: Load Task Board

```
Read .cc-persist/board.md → find the highest priority incomplete task
```

If there are tasks, announce what you'll work on.
If the board is empty, ask the user what they'd like to do.

### Step 4: Output Startup Summary

Format:
```
**Session restored.**
- Last focus: [from heartbeat]
- Handoff: [yes/no — if yes, summarize]
- Current task: [from board]
- Ready to go.
```

## --quick Mode

Only reads heartbeat (Step 1), skips handoff and board. For quick reconnects.

## First Run

If `.cc-persist/` doesn't exist, tell the user:
```
No cc-persist data found. Run the setup script first:
  bash <path-to>/setup.sh
Or I can set it up for you right now.
```
