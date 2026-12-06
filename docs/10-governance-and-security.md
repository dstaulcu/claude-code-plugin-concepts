# Governance and security

For administrators: how to decide which plugins and marketplaces an organisation allows, how that policy reaches every machine, and what to review before a plugin is listed. This is the "Administration scope" in the [ecosystem overview](../README.md).

![Managed settings sources and which applies first, delivering policy to every machine](../images/governance/managed-policy-precedence.png)

*Prompt: [managed-policy-precedence.prompt.md](../images/governance/managed-policy-precedence.prompt.md)*

## What a plugin can do

A plugin can run code on a user's machine through hooks, scripts and MCP servers, and can shape Claude's behaviour through skills, commands and agents. So installing a plugin means trusting its author. Governance is about deciding whom to trust, once, for everyone.

## How policy reaches machines

Managed plugin settings can be delivered three ways:

1. **Server-managed**: set in the claude.ai admin console.
2. **MDM policy**: pushed through device management.
3. **A `managed-settings.json` file** placed on the machine.

Users cannot override managed settings. Claude Code uses the **first source that delivers a policy key**, in the order above; if a higher source delivers even one unrelated policy key, plugin keys from a lower source may be ignored on that machine, unless merging is configured. Confirm the current precedence rules before relying on them.

## The two keys that matter most

| Key | What it does |
|---|---|
| `extraKnownMarketplaces` | Registers a marketplace on each machine |
| `enabledPlugins` | Names the plugins to install and enable; set a plugin to `false` to block it everywhere and hide it |

The same two keys can go in a repository's `.claude/settings.json` to prompt a single team to install your plugins when they open the repo. Plugins from a seed are not enabled on their own; list them in `enabledPlugins`.

An allowlist and blocklist for where plugins may come from (`strictKnownMarketplaces` and `blockedMarketplaces`) were reported but not confirmed; see Verify against.

## A review checklist for listing a plugin

- [ ] Owner and contact are named in the marketplace entry.
- [ ] Hooks (`hooks/hooks.json`) and scripts were read; no unexpected network calls or writes.
- [ ] MCP servers (`.mcp.json`) were reviewed: where they connect, what they can change, how secrets are supplied.
- [ ] Skills, commands and agents were read for instructions you would not want applied org-wide.
- [ ] Tool allowlists are as narrow as the task allows.
- [ ] Version is pinned and bumped on change; there is a rollback plan (set `enabledPlugins` to `false`).

## Authentication and central distribution

For a fuller pattern that ties every tool call to a user identity (gateway, token exchange, policy engine) and distributes plugins from one repo, see [Enterprise architecture](11-enterprise-architecture.md).

## Auditing

Decide what you need to see: which plugins are enabled where, which versions, and what they did. Check the current documentation for the usage and telemetry options available to your plan, then record the decision here.

## Verify against
- The file locations for `managed-settings.json` on each operating system.
- `strictKnownMarketplaces`, `blockedMarketplaces` and `managedSourcesBehavior`: names, values and effect.
- The precedence rules between server-managed, MDM and file sources.
- What usage and audit data is available, and on which plans.

## Sources
- [Manage plugins for your organisation](https://code.claude.com/docs/en/plugins/org)
- [Discover and install plugins](https://code.claude.com/docs/en/discover-plugins)
- [Plugins reference](https://code.claude.com/docs/en/plugins-reference)
