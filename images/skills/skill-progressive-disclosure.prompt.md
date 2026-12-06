---
title: How a skill loads
concept: skills
status: done
order: 2
model: Gemini
generated: 2026-12-05
aspect: 16:9
used_in: docs/05-skills.md
---

# How a skill loads

## Purpose
Show the three levels at which a skill enters context.

## Prompt
```text
Create a clean, modern technical infographic titled "HOW A SKILL LOADS" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: exactly three equal cards in a row, left to right, joined by two arrows. Each card has a numbered header, an icon, and one short line.

CARD 1 (slate blue header): "LEVEL 1: ALWAYS IN CONTEXT". Icon: a small label tag. Line: "name and description".
ARROW 1 label: "task matches".
CARD 2 (sage green header): "LEVEL 2: WHEN THE TASK MATCHES". Icon: an open document. Line: "SKILL.md body".
ARROW 2 label: "body points to it".
CARD 3 (warm gray header): "LEVEL 3: ONLY IF REFERENCED". Icon: a stack of files. Line: "scripts and reference files".

Below the cards, one centered line: "Small by default, detail on demand".

Exactly three cards, each appearing once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Exactly three cards in order, two labelled arrows
- [x] Every quoted word spelled exactly
- [x] The closing line appears once, below the cards
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-05): matched the prompt on the first run. Three cards in order, both arrows labelled, all quoted text exact, closing line once, no logos, 16:9. Each level title is split across the card header ("LEVEL N:") and the body ("ALWAYS IN CONTEXT" etc.), which reads correctly. Published.

## Alt text
A skill loads in three levels: name and description always, the body when the task matches, and files only if referenced.
