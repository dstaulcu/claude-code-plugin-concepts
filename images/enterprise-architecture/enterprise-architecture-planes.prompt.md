---
title: Enterprise reference architecture: four planes
concept: enterprise-architecture
status: todo
order: 7
model: Gemini
generated:
aspect: 16:9
used_in: docs/11-enterprise-architecture.md
---

# Enterprise reference architecture: four planes

## Purpose
Show the four planes of an enterprise Claude Code deployment and where enterprise policy applies.

## Prompt
```text
Create a clean, modern technical infographic titled "ENTERPRISE REFERENCE ARCHITECTURE" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray, with a darker warm taupe as the fourth colour. Render every word of text exactly as written below. Short text only. Aspect ratio 16:9, wide landscape.

LAYOUT: four equal columns left to right, with a thin double-headed arrow between each neighbouring pair, and one full-width banner along the bottom.

COLUMN 1 (slate blue header): "1. CLIENT WORKSTATION", subtitle "User scope". Three cards: "Claude Code CLI", "Local cache: skills and subagents", "PreToolUse hook".
COLUMN 2 (sage green header): "2. CENTRAL DISTRIBUTION", subtitle "Developer scope". Three cards: "Central git repo", "marketplace.json" (monospace), "Code owner review".
COLUMN 3 (warm gray header): "3. SECURE GATEWAY", subtitle "Admin scope". Two cards: "MCP gateway and API proxy", "mTLS terminated".
COLUMN 4 (warm taupe header): "4. IDENTITY AND POLICY", subtitle "Admin scope". Three cards: "Token service", "Directory and policy engine", "Target backends".

BOTTOM BANNER: "ENTERPRISE POLICY: managed settings on every client".

Exactly four columns. Columns 1, 2 and 4 have exactly three cards each; column 3 has exactly two cards. Each card appears once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [ ] Exactly four columns; three cards in columns 1, 2 and 4, two cards in column 3
- [ ] Every quoted word spelled exactly, title not cut off
- [ ] Bottom banner present once
- [ ] Column headers in the stated colours
- [ ] No logos or brand marks, no extra text
- [ ] 16:9 landscape, same palette as the other diagrams

## Iterations
- (none yet)

## Alt text
Four columns: client workstation, central distribution, secure gateway, and identity and policy, with an enterprise policy banner below.
