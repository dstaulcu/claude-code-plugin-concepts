# Glossary

Short definitions. Details live in the concept docs.

| Term | Meaning |
|---|---|
| **Plugin** | A folder of extensions (commands, agents, skills, hooks, MCP servers) bundled so it can be installed and enabled as one unit. See [Plugin anatomy](01-plugin-anatomy.md). |
| **Manifest** (`plugin.json`) | The plugin's metadata file, in `.claude-plugin/`. Name, version, description, author, and optional paths to components. |
| **Slash command** | A Markdown file in `commands/` that becomes `/command-name` (namespaced by plugin name when needed). A saved prompt with optional arguments. See [Commands in depth](06-commands.md). |
| **Skill** | A folder with a `SKILL.md` whose description tells Claude when to load it. Claude invokes it on its own when the task matches, or the user can call it. See [Skills in depth](05-skills.md). |
| **Subagent** (agent) | A Markdown file in `agents/` defining a specialist with its own prompt, tool allowlist and context window. See [Agents in depth](04-agents.md). |
| **Hook** | A command that Claude Code runs on a lifecycle event (for example before a tool call or at session start). Deterministic, unlike a prompt. See [Hooks in depth](07-hooks.md) and [Lifecycle](03-lifecycle-runtime.md). |
| **MCP server** | A Model Context Protocol server that exposes tools or data to Claude. A plugin can ship its configuration in `.mcp.json`. See [MCP servers in depth](08-mcp-servers.md). |
| **Marketplace** | A catalog (`.claude-plugin/marketplace.json`) listing plugins and where to fetch each. Hosted in a git repo or any reachable location. See [Marketplaces](02-marketplaces-distribution.md). |
| **Install scope** | Where an installed plugin is enabled: user-wide, per project (shared via the repo's settings), or local to one checkout. |
| **`${CLAUDE_PLUGIN_ROOT}`** | Variable that resolves to the plugin's install directory, used in hook and MCP commands so paths work wherever the plugin lands. |
| **Trust** | Plugins can run code (hooks, MCP servers, scripts). Installing one means trusting its author. See [Governance and security](10-governance-and-security.md). |
| **MCP gateway** | A server in front of backends that terminates the caller's connection, extracts their identity and exchanges it for a short-lived token. An enterprise pattern, not a Claude Code feature. See [Enterprise architecture](11-enterprise-architecture.md). |
| **Managed settings** | Organisation-set configuration (admin console, device management or a file) that users cannot override, for example which marketplaces and plugins are allowed. See [Governance and security](10-governance-and-security.md). |
