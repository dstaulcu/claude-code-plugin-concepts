---
title: Managed settings: which source applies
concept: governance
status: done
order: 6
model: Gemini
generated: 2026-12-05
aspect: 16:9
used_in: docs/10-governance-and-security.md
---

# Managed settings: which source applies

## Purpose
Show the three managed-settings sources and what they deliver to every machine.

## Prompt
```text
Create a clean, modern technical infographic titled "MANAGED SETTINGS: WHICH SOURCE APPLIES" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: on the left, three cards stacked top to bottom; on the right, one large card; an arrow from the stack to the right card.

LEFT STACK (slate blue headers), in this order:
1. "1. SERVER-MANAGED". Line: "claude.ai admin console".
2. "2. MDM POLICY". Line: "device management".
3. "3. MANAGED FILE". Monospace line: "managed-settings.json".

Beside the stack, one vertical label: "First source that delivers a policy applies".

RIGHT CARD (sage green header): "EVERY MACHINE". Two monospace lines inside: "extraKnownMarketplaces" and "enabledPlugins". Small line beneath: "Users cannot override".

Exactly three stacked cards and exactly one right card. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Exactly three stacked cards in order and one right card
- [x] Both monospace key names and the filename spelled exactly
- [x] The vertical label appears once
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-05): matched the prompt on the first run. Three stacked source cards in order, one right card, vertical label once, both key names and the filename exact, no logos, 16:9. Content caveat: the precedence rule it states ("first source that delivers a policy applies") comes from search results, not the full official page, and is listed under Verify against in docs/10-governance-and-security.md; re-check it and re-render if the rule differs. Published.

## Alt text
Three managed-settings sources in order of precedence delivering extraKnownMarketplaces and enabledPlugins to every machine.
