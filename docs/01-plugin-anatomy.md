# Plugin anatomy

A plugin is a directory. Claude Code looks for a manifest and a handful of well-known folders; everything is optional except the manifest.

```
my-plugin/
  .claude-plugin/
    plugin.json          manifest (required)
  commands/              slash commands, one .md per command
  agents/                subagents, one .md per agent
  skills/
    <skill-name>/
      SKILL.md           skill entry point (+ optional scripts, references)
  hooks/
    hooks.json           event hooks
  .mcp.json              MCP server definitions
  scripts/               helper scripts your hooks or commands call
```

Only `plugin.json` lives inside `.claude-plugin/`. The component folders sit at the plugin root, not inside it.

> _Diagram pending: run the prompt ([plugin-anatomy-overview.prompt.md](../images/plugin-anatomy/plugin-anatomy-overview.prompt.md)) in Gemini, store it with `tools/add-image.ps1`, then uncomment the line below._

<!-- ![Plugin anatomy: manifest and component folders around a plugin root](../images/plugin-anatomy/plugin-anatomy-overview.png) -->

## The manifest

```json
{
  "name": "my-plugin",
  "version": "0.1.0",
  "description": "What it does, in one line.",
  "author": { "name": "Your Name" }
}
```

`name` becomes the namespace (`/my-plugin:command`) and the install identifier. Keep it lowercase with hyphens. Default folder locations are discovered automatically; the manifest can override them with custom paths.

## Components

| Component | File | What it is | Who triggers it |
|---|---|---|---|
| Command | `commands/review.md` | A saved prompt, with optional arguments and frontmatter (allowed tools, description) | The user types `/review` |
| Skill | `skills/pdf/SKILL.md` | Instructions plus optional files, selected by its `description` | Claude, when the task matches; or the user |
| Subagent | `agents/security-reviewer.md` | A specialist with its own system prompt, tools and context | Claude delegates, or the user asks |
| Hook | `hooks/hooks.json` | A shell command bound to a lifecycle event | The harness, automatically |
| MCP server | `.mcp.json` | A tool/data server Claude can call | Claude, as a tool call |

Choosing between them:

- Need a **deterministic** action every time (format a file, block a command)? Use a **hook**.
- Need Claude to **know how** to do a kind of task, loaded only when relevant? Use a **skill**.
- Need a **shortcut** the user fires explicitly? Use a **command**.
- Need **isolated context** or restricted tools for a sub-task? Use a **subagent**.
- Need **live access** to a system or API? Use an **MCP server**.

## Referring to your own files

Installed plugins are copied to a cache directory, so never hardcode paths. Use `${CLAUDE_PLUGIN_ROOT}` in hook commands and MCP configs:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [{ "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/scripts/format.sh" }]
      }
    ]
  }
}
```

Files outside the plugin folder are not copied, so a plugin must be self-contained.

## Verify against
- Current plugin manifest fields and path overrides (official plugins reference).
- Skill frontmatter fields and command frontmatter fields.
- Whether `plugin.json` is still optional when default folders are used.
