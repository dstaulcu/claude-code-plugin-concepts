---
title: How a plugin brings an MCP server
concept: mcp-servers
status: todo
order: 4
model: Gemini
generated:
aspect: 16:9
used_in: docs/08-mcp-servers.md
---

# How a plugin brings an MCP server

## Purpose
Show how a plugin wires an MCP server into Claude.

## Prompt
```text
Create a clean, modern technical infographic titled "HOW A PLUGIN BRINGS AN MCP SERVER" on a warm off-white background, using rounded rectangular cards, flat vector icons, clean bold sans-serif typography, and subtle connecting arrows. Use the same muted palette throughout: slate blue, sage green and warm neutral gray. Render every word of text exactly as written below. Aspect ratio 16:9, wide landscape.

LAYOUT: exactly four equal cards in a row, left to right, joined by three arrows, with one strip underneath.

CARD 1 (sage green header): "1. PLUGIN". Icon: a folder. Line: ".mcp.json at the plugin root".
CARD 2 (sage green header): "2. ENABLED". Icon: a power switch. Line: "Server starts automatically".
CARD 3 (slate blue header): "3. MCP SERVER". Icon: a server rack. Line: "stdio, http or sse".
CARD 4 (slate blue header): "4. CLAUDE". Icon: a chat bubble. Line: "Calls its tools and reads its data".

BOTTOM STRIP, two short items side by side: "Paths use ${CLAUDE_PLUGIN_ROOT}" and "Check with /mcp".

Exactly four cards, each appearing once. Generous spacing and large legible text. No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [ ] Exactly four numbered cards in order
- [ ] Both bottom strip items present and spelled exactly, including ${CLAUDE_PLUGIN_ROOT}
- [ ] No extra text
- [ ] No logos or brand marks, no extra text
- [ ] 16:9 landscape, same palette as the other diagrams

## Iterations
- (none yet)

## Alt text
Four steps: a plugin with .mcp.json, the plugin enabled, the MCP server running, and Claude calling its tools.
