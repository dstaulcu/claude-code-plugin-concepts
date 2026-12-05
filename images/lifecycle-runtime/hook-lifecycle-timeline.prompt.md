---
title: Session lifecycle and hook events timeline
concept: lifecycle-runtime
status: todo
model: Gemini
generated:
aspect: 16:9
used_in: docs/03-lifecycle-runtime.md
---

# Session lifecycle and hook events timeline

## Purpose
Show when each hook event fires across a session and where skills and commands load.

## Prompt
```text
Create a clean, modern horizontal timeline infographic on a warm off-white background with flat vector icons and clean sans-serif text. Left to right milestones: "SessionStart", "UserPromptSubmit", "PreToolUse", "Tool runs", "PostToolUse", "Stop", "SessionEnd". Above the line, two small callouts: "Skill descriptions available from start; full SKILL.md loads only when matched" near the first milestones, and "Slash command text becomes the prompt" at UserPromptSubmit. Below the line, a loop arrow from PostToolUse back to PreToolUse labelled "repeats per tool call". Hook events in one accent colour, skills/commands in another. No extra text.
```

## Must contain
- [ ] Seven milestones in order, spelled exactly
- [ ] Loop arrow between PostToolUse and PreToolUse

## Iterations
- (none yet)

## Alt text
Timeline of a Claude Code session showing hook events firing from SessionStart to SessionEnd, with skill and command loading callouts.
