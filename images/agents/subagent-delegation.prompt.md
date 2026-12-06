---
title: Subagent delegation
concept: agents
status: todo
model: Gemini
generated:
aspect: 16:9
used_in: docs/04-agents.md
---

# Subagent delegation

## Purpose
Show that a subagent works in its own context with its own tools and returns only a summary to the main conversation.

## Prompt
```text
Create a clean, modern technical infographic titled "SUBAGENT DELEGATION" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: two large cards side by side with two arrows between them, and a strip of three small cards underneath.

LEFT CARD (slate blue header): "MAIN CONVERSATION". Icon: a chat bubble. Caption: "Your session and its context".

RIGHT CARD (sage green header): "SUBAGENT". Icon: a robot head. Three short lines inside the card: "Own context window", "Own system prompt", "Own tool list". Small monospace line beneath: "agents/code-reviewer.md".

ARROW 1, left to right, above the middle: label "1. Delegates a task".
ARROW 2, right to left, below the middle: label "2. Returns a summary".

BOTTOM STRIP, titled "WHY USE ONE", with exactly three cards:
- "KEEPS CONTEXT CLEAN"
- "RESTRICTS TOOLS"
- "REUSABLE SPECIALIST"

Exactly two large cards and exactly three small cards, each appearing once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [ ] Exactly two large cards and exactly three small cards, none duplicated
- [ ] Every quoted word spelled exactly, no stray punctuation
- [ ] Arrow 1 points left to right, arrow 2 right to left, each labelled
- [ ] No logos or brand marks, no extra text
- [ ] 16:9 landscape, same palette as the other diagrams

## Iterations
- (none yet)

## Alt text
Diagram of a main conversation delegating a task to a subagent that has its own context, prompt and tools, and getting a summary back.
