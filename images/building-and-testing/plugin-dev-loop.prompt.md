---
title: The plugin build loop
concept: building-and-testing
status: todo
order: 5
model: Gemini
generated:
aspect: 16:9
used_in: docs/09-building-and-testing.md
---

# The plugin build loop

## Purpose
Show the edit, run, validate, try, release loop.

## Prompt
```text
Create a clean, modern technical infographic titled "THE PLUGIN BUILD LOOP" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: exactly five numbered cards in a row, left to right, joined by four arrows. A return arrow runs underneath from card 5 back to card 1, labelled "repeat".

CARD 1 (slate blue header): "1. EDIT". Line: "components and manifest".
CARD 2 (slate blue header): "2. RUN". Monospace line: "claude --plugin-dir ."
CARD 3 (sage green header): "3. VALIDATE". Monospace line: "claude plugin validate ."
CARD 4 (sage green header): "4. TRY IT". Monospace line: "/plugin marketplace add ./path"
CARD 5 (warm gray header): "5. RELEASE". Line: "bump version, push".

Exactly five cards, each appearing once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [ ] Exactly five numbered cards in order, return arrow labelled "repeat"
- [ ] All three monospace commands spelled exactly
- [ ] No extra text
- [ ] No logos or brand marks, no extra text
- [ ] 16:9 landscape, same palette as the other diagrams

## Iterations
- (none yet)

## Alt text
A loop of five steps: edit, run, validate, try in a marketplace, and release, then repeat.
