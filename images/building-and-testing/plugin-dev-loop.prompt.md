---
title: The plugin build loop
concept: building-and-testing
status: done
order: 5
model: Gemini
generated: 2026-12-05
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
- [x] Exactly five numbered cards in order, return arrow labelled "repeat"
- [x] All three monospace commands spelled exactly
- [x] No extra text
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-05): matched the prompt on the first run. Five numbered cards in order, four arrows, "repeat" return arrow from card 5 to card 1, all three commands exact, no logos, 16:9. Cosmetic: the commands wrap across lines and the trailing "." in card 2 sits alone on its own line. Published.

## Alt text
A loop of five steps: edit, run, validate, try in a marketplace, and release, then repeat.
