---
title: What a hook exit code does
concept: hooks
status: done
order: 3
model: Gemini
generated: 2026-12-05
aspect: 16:9
used_in: docs/07-hooks.md
---

# What a hook exit code does

## Purpose
Show the three outcomes of a hook script by exit code.

## Prompt
```text
Create a clean, modern technical infographic titled "WHAT A HOOK'S EXIT CODE DOES" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: one card on the left, three outcome cards stacked on the right, each joined to the left card by an arrow, and one note strip along the bottom.

LEFT CARD (slate blue header): "HOOK SCRIPT". Icon: a terminal window. Line: "runs on an event".

OUTCOME CARD 1 (sage green header): "EXIT 0". Line: "Success. Stdout can add context."
OUTCOME CARD 2 (warm gray header, with a small stop icon): "EXIT 2". Line: "Blocking error. stderr goes to Claude. On PreToolUse the tool call is blocked."
OUTCOME CARD 3 (slate blue header): "ANY OTHER NON-ZERO". Line: "Non-blocking error. Shown to you; the action continues."

BOTTOM NOTE STRIP: "PostToolUse: exit 2 cannot undo a tool that already ran."

Exactly one left card, exactly three outcome cards and exactly one note strip. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Exactly three outcome cards plus one left card and one note
- [x] Every quoted word spelled exactly (PreToolUse and PostToolUse capitalised as written)
- [x] No extra icons carrying text
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-05): matched the prompt on the first run. One left card, three outcome cards, one note strip, all quoted text exact (PreToolUse and PostToolUse capitalised), no logos, 16:9. Minor: the stop-sign icon on EXIT 2 contains the word "STOP", the only text not in the prompt. To remove it next time, say "a plain octagon with no text". Published.

## Alt text
A hook script and its three outcomes: exit 0 success, exit 2 blocking error, other non-zero non-blocking error.
