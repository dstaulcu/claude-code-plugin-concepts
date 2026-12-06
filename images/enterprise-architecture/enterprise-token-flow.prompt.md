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
Create a clean, modern sequence diagram titled "HOW A TOOL CALL IS AUTHENTICATED" on a warm off-white background. Flat vector style, rounded shapes, clean bold sans-serif text, clear arrows. Palette: slate blue, sage green, warm neutral gray, and a darker warm taupe. Render every word exactly as written. Short text only. Aspect ratio 16:9, wide landscape.

ACTORS: five large circular icons across the top, evenly spaced, each with a thin vertical dashed line running down the page beneath it. Name under each icon:
1. A laptop icon (slate blue): "WORKSTATION"
2. A gate icon (warm gray): "GATEWAY"
3. A key icon (taupe): "TOKEN SERVICE"
4. A shield with a check mark icon (taupe): "POLICY ENGINE"
5. A database icon (sage green): "BACKEND"

MESSAGES: five horizontal arrows between the dashed lines, top to bottom, each with a short label above it and a small icon chip sitting on the arrow:
- Arrow from WORKSTATION to GATEWAY, label "1. request", chip: a small blue certificate badge.
- Arrow from GATEWAY to TOKEN SERVICE (it must end at the TOKEN SERVICE dashed line, not go past it), label "2. exchange", one blue certificate badge chip.
- Arrow from TOKEN SERVICE back to GATEWAY (it must start at the TOKEN SERVICE dashed line), label "3. short-lived token", chip: a taupe key tag with a small clock.
- Arrow from GATEWAY to POLICY ENGINE, label "4. allowed?", chip: a small question mark. A dashed return arrow from POLICY ENGINE to GATEWAY with a green check mark chip and no text label.
- Arrow from GATEWAY to BACKEND, label "5. scoped request", chip: the taupe key tag with the clock.

A pale taupe bracket spans the GATEWAY dashed line from arrow 1 to arrow 5.

BOTTOM STRIP, full width: "The client never holds a backend credential".

Exactly five actors, five numbered arrows, one dashed return arrow and one bottom strip. Each appears once. Generous spacing, large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Sequence diagram: five actors with dashed lifelines, five numbered arrows, one unlabelled dashed return arrow
- [x] Arrow 2 ends at TOKEN SERVICE and arrow 3 starts there (fixed by hand; see Iterations)
- [x] Every quoted word spelled exactly; no unquoted text
- [x] Certificate chip on arrows 1 and 2, token-with-clock chip on arrows 3 and 5
- [x] Bottom strip present once
- [x] No logos or brand marks, 16:9, same palette as the other diagrams

## Iterations
- v1 (2026-12-06, replaced): five labelled cards in a row. Passed the text check but was only words: nothing showed what moves or changes. Archived in history/.
- v2 (2026-12-06, published): sequence-diagram prompt above. Shows the certificate becoming a short-lived token. Two flaws in the render: arrow 2 ran past TOKEN SERVICE to POLICY ENGINE and arrow 3 started at POLICY ENGINE (wrong: implies the policy engine issues the token), and the dashed return arrow carried an unquoted word. A same-chat follow-up asking for the fixes returned an identical image, so they were made on the pixels: arrow 2 shortened with arrow 1's own arrowhead (second certificate chip removed), arrow 3's tail trimmed to start at the token service, the stray word erased and the dashed lifelines rebuilt. The prompt above has the corrections written in for a clean regeneration.

## Alt text
Sequence diagram: the workstation sends a request with its certificate to the gateway, which exchanges it at the token service for a short-lived token, asks the policy engine if the call is allowed, then sends a scoped request to the backend. The client never holds a backend credential.
