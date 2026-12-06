---
title: Which component do I need
concept: plugin-anatomy
status: done
order: 1
model: Gemini
generated: 2026-12-05
aspect: 16:9
used_in: docs/01-plugin-anatomy.md
---

# Which component do I need

## Purpose
Help a reader pick hook, skill, command, subagent or MCP server from a plain question.

## Prompt
```text
Create a clean, modern technical infographic titled "WHICH COMPONENT DO I NEED?" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: exactly five horizontal rows. Each row has a slate blue question card on the left, an arrow in the middle, and a sage green answer card on the right.

ROW 1: question "Must happen every time?" -> answer "HOOK".
ROW 2: question "Claude should know how, when relevant?" -> answer "SKILL".
ROW 3: question "I want a shortcut I type?" -> answer "COMMAND".
ROW 4: question "Needs its own context or fewer tools?" -> answer "SUBAGENT".
ROW 5: question "Needs live access to a system?" -> answer "MCP SERVER".

Exactly five rows, each appearing once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Exactly five rows, none duplicated
- [x] Every question and answer spelled exactly
- [x] Answers are in the green cards, questions in the blue cards
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-05): matched the prompt on the first run. Five rows, each once, all question and answer text exact, blue questions and green answers, no logos, 16:9. Cosmetic only: a faint stray glyph at the left of row 2 and a small server-rack icon beside MCP SERVER (neither carries text). Published.

## Alt text
Five questions each leading to a component: hook, skill, command, subagent or MCP server.
