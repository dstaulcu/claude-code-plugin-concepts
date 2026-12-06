# MCP servers in depth

An **MCP server** (Model Context Protocol) exposes tools, data or prompts to Claude. A plugin can bundle one, so installing the plugin also gives Claude live access to a system, such as a ticket tracker, a database or an internal API.

![How a plugin brings an MCP server: .mcp.json, auto-start on enable, Claude calls its tools](../images/mcp-servers/mcp-plugin-wiring.png)

*Prompt: [mcp-plugin-wiring.prompt.md](../images/mcp-servers/mcp-plugin-wiring.prompt.md)*

## Declaring one in a plugin

Either a `.mcp.json` at the plugin root:

```json
{
  "mcpServers": {
    "tickets": {
      "command": "${CLAUDE_PLUGIN_ROOT}/servers/tickets",
      "args": ["--read-only"],
      "env": { "TICKETS_URL": "https://tickets.example.com" }
    }
  }
}
```

or inline under `mcpServers` in `plugin.json`. The manifest field can also point at a `.json` file, an MCP bundle, or an array mixing these; when the same server name appears twice, the later declaration wins.

- Use **`${CLAUDE_PLUGIN_ROOT}`** for anything bundled with the plugin, never a hard-coded path.
- Servers **start automatically when the plugin is enabled**; there is no separate step.
- Transports include local **stdio** processes and remote **HTTP/SSE** endpoints. Check the MCP reference for the field names of each.
- Run `/mcp` in a session to see which servers loaded and whether they connected.

## MCP server vs the other components

| You need... | Use |
|---|---|
| Live data or actions in an external system | **MCP server** |
| Instructions for how to do a kind of task | Skill |
| A fixed, automatic check | Hook |
| An isolated worker | Subagent |

MCP tools are *capabilities*; skills and agents are *how to use them*. A good pairing is an MCP server for the system plus a skill that teaches Claude your team's conventions for using it.

## Authentication

How a server authenticates callers is a design decision outside the plugin file. For an enterprise pattern with a gateway, short-lived tokens and policy checks, see [Enterprise architecture](11-enterprise-architecture.md).

## Safety

- An MCP server runs code with your permissions and may reach the network. Review it as you would any dependency.
- Prefer **read-only** servers or flags where the task allows.
- Keep secrets in environment variables supplied by the user, not in `.mcp.json`.
- Tool permissions (allow, ask, deny) still apply to the tools a server adds. Administrators can restrict which servers are permitted (see [Governance and security](10-governance-and-security.md)).
- A subagent defined in a plugin cannot declare its own MCP servers; put them at plugin level (see [Agents in depth](04-agents.md)).

## Verify against
- The exact tool-name format for plugin-provided servers (a `plugin:`-prefixed server name was reported, and `mcp__` tool names; neither confirmed).
- Supported transports and the config fields for each.
- Behaviour when two plugins declare the same server name.
- How an organisation allowlist interacts with plugin-bundled local servers.

## Sources
- [Plugins reference](https://code.claude.com/docs/en/plugins-reference)
- [MCP in Claude Code](https://code.claude.com/docs/en/mcp)
