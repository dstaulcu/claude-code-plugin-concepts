---
title: Plugin anatomy overview
concept: plugin-anatomy
status: todo
model: Gemini
generated:
aspect: 16:9
used_in: docs/01-plugin-anatomy.md
---

# Plugin anatomy overview

## Purpose
Show that a plugin is a folder with one manifest and five optional component types, and who triggers each.

## Prompt
```text
Create a clean, modern technical diagram on a warm off-white background with flat vector icons and clean sans-serif text. Center: a folder labeled "my-plugin". Inside it a small box ".claude-plugin/plugin.json" labelled "Manifest (required)". Around the folder, five rounded cards connected by thin lines: "commands/ — Slash commands (user types /name)", "skills/ — SKILL.md (Claude loads when relevant)", "agents/ — Subagents (isolated context)", "hooks/ — hooks.json (runs on events)", ".mcp.json — MCP servers (tools and data)". Use one consistent accent colour per card. No extra text, no logos.
```

## Must contain
- [ ] Manifest shown inside `.claude-plugin/`, other folders at plugin root
- [ ] Exactly five component cards, spelled correctly

## Iterations
- (none yet)

## Alt text
A plugin folder with its manifest at the centre and five component folders around it: commands, skills, agents, hooks and MCP servers.
