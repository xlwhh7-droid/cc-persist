---
name: handoff
description: Emergency context save — quickly capture session state for the next session to resume. Use when a session is about to end unexpectedly, context is getting full, or you need to switch contexts. Trigger words: "handoff", "save context", "pass the baton", "context full".
user-invocable: true
argument-hint: "[--brief one-paragraph summary only]"
effort: low
---

# /handoff — Emergency Context Save

## Purpose

Quickly capture everything the next session needs to resume your work. This is your session's "save game".

## Flow

### Step 1: Scan Current Context

Automatically gather:

1. **What you were doing**: The main task/goal of this session
2. **What's done**: Completed steps or changes
3. **What's not done**: Remaining work
4. **Key decisions**: Important choices made and why
5. **Files changed**: List of modified files
6. **Blockers**: Anything preventing progress

### Step 2: Write Handoff

Write to `.cc-persist/handoff.md`:

```markdown
# Handoff — [Topic] [Date]

## TL;DR
[One sentence: what's happening and where it stands]

## Done
- [Bullet list of completed items]

## Not Done
- [ ] [Remaining tasks with checkboxes]

## Decisions
- [Key decision]: [Reason]

## Files Changed
- [path/to/file] — [what changed]

## Context
[Any additional context the next session needs]
```

### Step 3: Also Update Heartbeat

Quick-update `.cc-persist/heartbeat.md` to reflect the handoff state:
```
Focus: [Handoff pending — see handoff.md]
```

### Step 4: Confirm

```
**Handoff saved.** Next session will pick this up automatically via /boot.
```

## --brief Mode

Skip the detailed sections. Just write TL;DR + Not Done list.
