---
title: Claude-Code scalable ecosystem overview (three scopes)
concept: ecosystem-overview
status: done
model: Gemini
generated: 2026-12-05
aspect: 16:9
used_in: README.md
---

# Claude-Code scalable ecosystem overview (three scopes)

## Purpose
Show the three audiences of the ecosystem at a glance: users (daily use), developers (plugin architecture) and administrators (governance), joined by an "Ecosystem Integration" banner.

## Prompt
```text
Create a clean, modern technical infographic titled "CLAUDE-CODE: SCALABLE ECOSYSTEM OVERVIEW" on a warm off-white background with rounded rectangular cards, flat vector icons, clean sans-serif typography, and subtle connecting lines.

Arrange the layout into three equal-width vertical columns above a full-width bottom banner:

Column 1 — Left (Muted Slate Blue Header & Tint):
* Header: "THE USER SCOPE" / Subtitle: "DAILY USE & COMMANDS"
* Top Visual: Dark-mode terminal window showing custom slash commands (/ask, /refactor, /jira-ticket).
* Row 1: Icon of a developer at a laptop with speech bubbles. Text: "INTERACTING WITH CLAUDE" — Prompting, using skills, getting suggestions.
* Row 2: Speech bubble icon next to a gear/cog icon. Text: "STANDARD & CUSTOM SKILLS" — How Claude uses built-in and installed skills.
* Row 3: Gear/settings icon. Text: "PERSONAL CONFIGURATION" — (~/.claude/settings.json for user preferences).
* Footer Box: "KEY TAKEAWAY:" Empowers individual productivity and personalizes the development experience.

Column 2 — Center (Muted Sage Green Header & Tint):
* Header: "THE DEVELOPER SCOPE" / Subtitle: "PLUGIN DEVELOPMENT & ARCHITECTURE"
* Main Diagram: Directory tree diagram rooted at a folder labeled "plugin" containing .claude-plugin/plugin.json and code blocks, with arrows pointing right to four labeled components:
  1. PLUGIN MANIFEST (.claude-plugin/plugin.json — Metadata & configuration)
  2. SKILLS & GUIDES (Markdown for Claude)
  3. HOOKS & AUTOMATIONS (Deterministic logic)
  4. SCRIPTS & MCP (Executables / Model Context Protocol)
* Bottom Row: Git branching diagram icon pointing right to "VERSION CONTROL" — Git integration for team sharing.
* Footer Box: "KEY TAKEAWAY:" Provides the tools to extend Claude's capabilities and create shareable, reproducible workflows.

Column 3 — Right (Warm Neutral Gray Header & Tint):
* Header: "THE ADMINISTRATION SCOPE" / Subtitle: "GOVERNANCE & DEPLOYMENT"
* Row 1: Shield with checkmark pointing to a security badge icon. Text: "ENTERPRISE POLICY" — Enforcing safety and compliance rules.
* Row 2: Group of users icon pointing to "PLUGIN MARKETPLACE MANAGEMENT" — Approving and curating private and public plugins for the team.
* Row 3: Cloud icon pointing to "ORGANIZATIONAL DEPLOYMENT" — Global settings, license management.
* Row 4: Padlock with key pointing to a security lock badge. Text: "SECURITY AUDITING" — Monitoring plugin usage and access.
* Footer Box: "KEY TAKEAWAY:" Ensures secure, compliant, and consistent use of Claude-Code across the organization.

Bottom Banner:
* A full-width light sage green bar spanning beneath all three columns with upward connector lines linking to the columns above, centered text reading "ECOSYSTEM INTEGRATION".

No logos or brand marks anywhere; the title is text only.
```

## Must contain (check after generating)
- [x] Three columns: User (slate blue), Developer (sage green), Administration (warm gray)
- [x] Full-width "ECOSYSTEM INTEGRATION" banner with connector lines
- [x] Center column has exactly four component labels, no duplicate "PLUGIN MANIFEST"
- [x] Terminal window text is legible (no garbled command lines)

## Iterations
- v2 (2026-12-05): re-run with the tightened prompt. Fixed the duplicated "PLUGIN MANIFEST" label and the garbled terminal text; four numbered components now align with their arrows. New defect: a logo-like swirl icon appeared left of the title, which does not belong in a Claude Code graphic. Next prompt should add "no logos or brand marks anywhere, title text only".
- v1 (2026-12-05): Layout and colours matched. Defects: center column repeated "PLUGIN MANIFEST" (second one should read "SKILLS & GUIDES" subtitle shifted up, with the four labels aligned to the four arrows); terminal window text was garbled ("jira vs h: /ask"); "Markdown for Claude" appeared under the wrong label. The prompt above was tightened to fix these, not yet re-run.
- Content caveat: "Enterprise Policy" and "Security Auditing" are admin concepts; confirm wording against current managed-settings docs before publishing.
- Attempts after v2, not published (2026-12-05): (a) full prompt re-run came back portrait, 768x1376, with a rebuilt layout; (b) a landscape re-run had text errors ("private" duplicated, "team" dropped, stray closing parentheses); (c) a targeted text-fix follow-up fixed some of them but introduced new typos ("Enfercing", "creare"). Each Gemini text-fix pass broke something else.
- v3 (2026-12-05, published): v2 with the logo-like icon painted out by hand (a 49x50 px box at x172-220, y24-73 filled with the sampled background colour). A manual edit, not a Gemini render, so every word of text is v2's. The no-logo line above is now part of the prompt for any future re-run.

## Alt text
Three-column infographic of the Claude Code ecosystem: user scope, developer scope with a plugin directory tree, and administration scope, joined by an Ecosystem Integration banner.
