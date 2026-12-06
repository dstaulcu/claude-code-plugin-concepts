---
title: Plugin anatomy overview
concept: plugin-anatomy
status: done
model: Gemini
generated: 2026-12-05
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
- [x] Manifest shown inside `.claude-plugin/`, other folders at plugin root
- [x] Exactly five component cards, spelled correctly

## Iterations
- v1 (2026-12-05): six cards instead of five; `agents/ — Subagents (isolated context)` appeared twice. Not published (#2 closed, retry tracked in #5).
- v2 (2026-12-05): follow-up prompt in the same chat: "Keep the exact same style, colours, icons and the central folder. Fix one error: there must be exactly FIVE component cards... Delete the duplicate. Arrange the five evenly around the folder with a thin connecting line from each." Result: exactly five cards, each once, spelled correctly, no logos. Side effect: the `.claude-plugin/plugin.json` "Manifest (required)" box inside the folder was dropped. Published as is; the manifest is covered in the doc text. To restore it, re-run with "Inside the my-plugin folder, add a small box reading .claude-plugin/plugin.json and Manifest (required)".
- v3 (2026-12-05): follow-up asking to restore the manifest box inside the folder. Result: exactly five cards, each once and spelled correctly; `.claude-plugin/plugin.json` with "Manifest (required)" is back inside the my-plugin folder; no logos, 16:9. Published.

## Alt text
A plugin folder named my-plugin containing its .claude-plugin/plugin.json manifest, with five component cards around it: commands, skills, agents, hooks and MCP servers.
