# Path for users

You install and run plugins. Goal: know what you are adding and how to stay in control.

1. [Glossary](../00-glossary.md): skim the terms.
2. [Plugin anatomy](../01-plugin-anatomy.md): read "Components" so you know a plugin can contain commands, skills, hooks and MCP servers.
3. [Marketplaces](../02-marketplaces-distribution.md): read "User flow" to add a marketplace and install a plugin.
4. [Lifecycle](../03-lifecycle-runtime.md): read "Permissions and trust".
5. [Skills](../05-skills.md) and [Commands](../06-commands.md): what you will actually type and what triggers on its own.
6. [Governance and security](../10-governance-and-security.md): "What a plugin can do" and the review checklist, which also works as a personal one.

## Checklist before enabling a plugin
- [ ] Do you know and trust the author or marketplace owner?
- [ ] Have you read its `hooks/hooks.json`, `.mcp.json` and any scripts they call?
- [ ] Is the install scope right (user, project, or local)?
- [ ] Do you know how to disable or uninstall it (`/plugin`)?

Personal preferences live in `~/.claude/settings.json`; custom slash commands you type daily come from your own `~/.claude/commands/` or from installed plugins.
