---
title: Enterprise reference architecture
concept: enterprise-architecture
status: done
order: 7
model: Gemini
generated: 2026-12-06
aspect: 16:9
used_in: docs/11-enterprise-architecture.md
---

# Enterprise reference architecture

## Purpose
Show the four planes of an enterprise Claude Code deployment and where enterprise policy applies.

## Prompt
```text
Create a clean, modern architecture diagram titled "ENTERPRISE REFERENCE ARCHITECTURE" on a warm off-white background. Use rounded cards, flat vector icons, clean bold sans-serif text, and clear arrows with short labels. Palette: slate blue, sage green, warm neutral gray, and a darker warm taupe. Render every word exactly as written. Short text only. Aspect ratio 16:9, wide landscape.

TOP BANNER, full width under the title, warm taupe: "ENTERPRISE POLICY: managed settings on every workstation". A thin line runs from the banner down to the WORKSTATION zone.

LAYOUT: three zones from left to right, with one card above the left zone.

ZONE 1, left, slate blue outline, zone label "WORKSTATION". One large card "Claude Code" with two small lines under it: "Skills and subagents" and "PreToolUse hook".

ABOVE ZONE 1: a sage green card "CENTRAL GIT REPO" with one small monospace line "marketplace.json". A downward arrow from this card into the WORKSTATION zone, labelled "plugins".

ZONE 2, centre, drawn with a dashed warm taupe boundary, zone label "TRUST BOUNDARY". Three cards stacked top to bottom: "MCP GATEWAY" with the small line "terminates mTLS", then "TOKEN SERVICE", then "POLICY ENGINE". A short arrow from MCP GATEWAY down to TOKEN SERVICE labelled "exchange", and a short arrow from MCP GATEWAY down to POLICY ENGINE labelled "check".

ZONE 3, right, sage green outline, zone label "BACKENDS". One large card "DATA AND APIS".

MAIN ARROWS: from the Claude Code card to the MCP GATEWAY card, labelled "request with identity". From the MCP GATEWAY card to the DATA AND APIS card, labelled "scoped request".

Exactly six cards, three zone labels, one banner and five arrow labels (plugins, request with identity, exchange, check, scoped request). Each appears once. Generous spacing, large legible text, arrows clearly connecting the cards. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [x] Three zones (workstation, trust boundary with a dashed outline, backends) plus the repo card above the workstation
- [x] Exactly six cards, one banner, five labelled arrows, each once
- [x] Every quoted word spelled exactly
- [x] The banner stands alone (its stray connector to the CENTRAL GIT REPO card was removed by hand; see Iterations)
- [x] No logos or brand marks, no extra text
- [x] 16:9 landscape, same palette as the other diagrams

## Iterations
- v1 (2026-12-06, not published): the original prompt asked for "four columns" of cards and got exactly that: correct text, but four side-by-side lists with no flow, and a stub third column. Replaced the prompt with the zone-and-arrow version above.
- v2 (2026-12-06, published): zone prompt above. Text exact, six cards, five labelled arrows, dashed trust boundary, no logos, 16:9. Known flaw: the thin line from the ENTERPRISE POLICY banner runs to the CENTRAL GIT REPO card rather than into the WORKSTATION zone, which wrongly implies the policy applies to the repo. A same-chat follow-up asking to reroute it returned an identical image. Also: the POLICY ENGINE "check" arrow starts at TOKEN SERVICE rather than MCP GATEWAY (reads as a chain; acceptable). A third render (also identical in content) confirmed Gemini would not move it.

- v3 (2026-12-06, published): v2 with the stray banner connector erased deterministically (System.Drawing inpaint of the line pixels only; card, banner and dashed boundary untouched). The banner now stands alone, which reads correctly as policy applying everywhere. For a clean regeneration, change the banner sentence to: "The banner stands alone: no lines or arrows connect to it."

## Alt text
Enterprise reference architecture: a central git repo supplies plugins to the workstation, whose requests pass a trust boundary holding an MCP gateway, token service and policy engine before reaching the backends, under an enterprise policy banner.
