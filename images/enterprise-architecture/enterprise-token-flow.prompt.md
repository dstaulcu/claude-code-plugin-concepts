---
title: How a tool call is authenticated
concept: enterprise-architecture
status: done
order: 8
model: Gemini
generated: 2026-12-06
aspect: 16:9
used_in: docs/11-enterprise-architecture.md
---

# How a tool call is authenticated

## Purpose
Show the five steps from workstation identity to scoped backend data.

## Prompt
```text
Create a clean, modern technical infographic titled "HOW A TOOL CALL IS AUTHENTICATED" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray, with a darker warm taupe as the fourth colour. Render every word of text exactly as written below. Short text only. Aspect ratio 16:9, wide landscape.

LAYOUT: exactly five equal cards in a row, left to right, joined by four arrows, with one strip underneath.

CARD 1 (slate blue header): "1. WORKSTATION". Icon: a laptop. Line: "Presents certificate or SSO identity".
CARD 2 (warm gray header): "2. GATEWAY". Icon: a gate. Line: "Extracts the user identity".
CARD 3 (warm taupe header): "3. TOKEN SERVICE". Icon: a key. Line: "Exchanges it for a short-lived token".
CARD 4 (warm taupe header): "4. POLICY ENGINE". Icon: a shield with a check mark. Line: "Checks access rules for this user".
CARD 5 (sage green header): "5. BACKEND". Icon: a database. Line: "Returns only data this user may see".

BOTTOM STRIP: "The client never holds a backend credential".

Exactly five cards, each appearing once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Exactly five numbered cards in order, four arrows
- [x] Every quoted word spelled exactly
- [x] Bottom strip present once
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-06, published): first render passed every check. Five numbered cards in order, four arrows, all text exact, strip once, correct icons, no logos, 16:9.

## Alt text
Five steps: workstation presents identity, gateway extracts it, token service exchanges it for a short-lived token, policy engine checks access, backend returns only permitted data.
