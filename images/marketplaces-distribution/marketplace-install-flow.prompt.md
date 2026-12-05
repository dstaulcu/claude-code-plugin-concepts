---
title: Marketplace to installed plugin flow
concept: marketplaces-distribution
status: done
model: Gemini
generated: 2026-12-05
aspect: 16:9
used_in: docs/02-marketplaces-distribution.md
---

# Marketplace to installed plugin flow

## Purpose
Show the path from a plugin repo, to a marketplace catalog, to a plugin enabled in a user's session.

## Prompt
```text
Create a clean, modern technical infographic titled "MARKETPLACES & DISTRIBUTION: FROM PLUGIN TO INSTALLED" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below, with no extra text, no logos and no placeholder lorem ipsum.

LAYOUT: a left-to-right flow of four equal-width cards joined by arrows, numbered 1 to 4. Below the flow, a full-width strip with three small cards. Aspect ratio 16:9.

CARD 1 (sage green header): "1. PLUGIN REPO". Icon: a folder. Caption: "my-plugin". Small line beneath: ".claude-plugin/plugin.json".

CARD 2 (sage green header): "2. MARKETPLACE". Icon: a storefront. Caption: "team-tools". Small line beneath: ".claude-plugin/marketplace.json". Beneath that, a small shield-with-checkmark badge labeled "Review before listing".

CARD 3 (slate blue header): "3. USER INSTALLS". Icon: a dark terminal window containing exactly these two lines of monospace text:
/plugin marketplace add org/team-tools
/plugin install my-plugin@team-tools

CARD 4 (slate blue header): "4. ENABLED IN SESSION". Icon: a check mark in a circle. Caption: "Cached locally". Small line beneath: "Scope: user, project or local".

BOTTOM STRIP, titled "WHERE MARKETPLACES LIVE", with three cards:
- "PUBLIC GITHUB" with the caption "Open-source sharing"
- "PRIVATE GIT" with the caption "Team and enterprise"
- "LOCAL FOLDER" with the caption "Develop and test"

Keep generous spacing, large legible text, and consistent icon style. Do not add any other words.
```

## Must contain
- [x] Four numbered cards in order, arrows left to right
- [x] Both slash commands in card 3 spelled exactly
- [x] Bottom strip has exactly three cards
- [x] No extra words added by Gemini

## Iterations
- v1 (2026-12-05): matched the prompt on the first run; all text exact, no extra words or logos. Minor: card 3's lower half is empty space.

## Alt text
Flow from a plugin repository to a marketplace catalog, to the install commands, to an enabled plugin.
