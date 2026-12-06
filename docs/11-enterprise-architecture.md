# Enterprise architecture: authentication and central distribution

A reference pattern for organisations that want Claude Code skills, subagents and MCP tools distributed from one place, with every tool call tied to a real user identity and checked by policy. It extends [Governance and security](10-governance-and-security.md) with the authentication path.

> This is a **design pattern**, not a product feature. Some parts are Claude Code features (marketplaces, managed settings, hooks, MCP). The rest (gateway, token service, directory, policy engine) is infrastructure your organisation builds or buys. The table below marks which is which.

![Enterprise reference architecture: a central git repo supplies plugins to the workstation, whose requests cross a trust boundary (MCP gateway, token service, policy engine) to the backends, under an enterprise policy banner](../images/enterprise-architecture/enterprise-architecture-planes.png)

*Prompt: [enterprise-architecture-planes.prompt.md](../images/enterprise-architecture/enterprise-architecture-planes.prompt.md)*

## The four planes

| Plane | Audience scope | What lives there | Claude Code feature or your infrastructure? |
|---|---|---|---|
| **1. Client workstation** | User | Claude Code CLI, a local cache of skills and subagents, a `PreToolUse` hook, a local MCP process for shell tools | Claude Code (CLI, plugins, hooks, stdio MCP). Workstation identity (certificate, Kerberos or SSO) is your infrastructure. |
| **2. Central distribution** | Developer | A central git repo holding the marketplace: `marketplace.json`, a `core` area of pre-enabled packs, a `domain` area of team workflows, review rules (code owners) | Marketplace format is Claude Code. The repo host and review rules are yours. |
| **3. Secure gateway** | Administrator | An MCP gateway or API proxy that terminates mutual TLS and extracts the caller's identity | Your infrastructure. Claude Code is the client. |
| **4. Identity and policy** | Administrator | A token service, a directory (for example LDAP), a policy engine for fine-grained access rules, and the target backends | Your infrastructure. |

The diagram groups these into three zones: the workstation (plane 1), a trust boundary holding the gateway, token service and policy engine (planes 3 and 4), and the backends, with the central repo (plane 2) supplying plugins. The banner across the top is **enterprise policy**: managed settings on every workstation (see below) so users cannot bypass the pattern.

## How a tool call is authenticated

> _Diagram pending: run the prompt ([enterprise-token-flow.prompt.md](../images/enterprise-architecture/enterprise-token-flow.prompt.md)) in Gemini, store it with `tools/add-image.ps1 -Embed`._

<!-- ![How a tool call is authenticated: workstation identity, gateway, token exchange, policy check, scoped data](../images/enterprise-architecture/enterprise-token-flow.png) -->

1. The **workstation** presents an identity: a device certificate for mutual TLS, or a short-lived SSO or Kerberos credential.
2. The **gateway** terminates the connection and extracts who the caller is (the subject and user identity from the certificate or token).
3. The gateway asks the **token service** for a **short-lived downstream token** on the user's behalf (an OAuth token exchange, often called on-behalf-of). A lifetime of minutes, for example 15, limits what a leaked token is worth.
4. The **policy engine** evaluates fine-grained rules (attribute-based access control) for this user and this request, using attributes from the **directory**.
5. The **backend** (databases, ticketing, file storage) returns only what that user is allowed to see.

The point of the pattern: the client never holds a backend credential. The gateway turns "this machine and this user" into a narrow, expiring token at the moment of use.

## How the pieces map to Claude Code

- **Central marketplace.** The central repo is a plugin marketplace (`.claude-plugin/marketplace.json`), so skills, subagents, hooks and MCP configuration ship as plugins. See [Marketplaces and distribution](02-marketplaces-distribution.md). Review rules on the repo are the listing gate described in [Governance and security](10-governance-and-security.md).
- **Locking the client down.** Managed settings can restrict which marketplaces users may add (`strictKnownMarketplaces`) and make the MCP allowlist authoritative: set `allowedMcpServers` together with `allowManagedMcpServersOnly: true` in a managed source, so user and project allowlists are ignored. A user can still deny a server for themselves, but cannot add one outside the list.
- **Pre-enabled packs.** `extraKnownMarketplaces` plus `enabledPlugins` in managed settings install the `core` packs on every machine.
- **Remote MCP through the gateway.** The gateway is an HTTP MCP server from Claude Code's point of view. See [MCP servers in depth](08-mcp-servers.md) for transports and for how auth is configured.
- **Local MCP for shell tools.** A stdio MCP process runs on the workstation for local CLI work; it needs no backend credential.
- **A `PreToolUse` hook** can check that a token or tag is present before a tool call proceeds. See [Hooks in depth](07-hooks.md).

## Design notes

- **Enforce on the server, not the client.** A hook runs with the user's own permissions on the user's machine, so it is a convenience and an early warning, not a security boundary. Real enforcement belongs at the gateway and the policy engine, which the user cannot edit.
- **Identity at the edge.** Extract identity once, at the gateway, and pass a verified token inward. Backends should trust the token service, not the client.
- **Short lifetimes, narrow scopes.** Exchange for a token scoped to the backend and the user, and let it expire quickly.
- **One list of allowed things.** Keep the allowed marketplaces and MCP servers in managed settings, owned by the same team that runs the gateway.
- **Test the authentication path end to end** before designing around it (see the cautions below).

## Cautions

- **Mutual TLS is not part of the MCP specification**, which treats authorisation as optional. Whether Claude Code presents a client certificate to an MCP endpoint, and how, needs testing in your environment; do not assume it.
- **Dynamic auth headers for HTTP MCP servers** (a helper command that prints headers) were reported, and so was a bug where configured headers were not attached to requests. Confirm the current behaviour before relying on it.
- **Names from the shared design that are not generalised here:** an internal repo path and a "JACO" policy engine appeared in the source diagram. They were left out; replace "policy engine" with your product.

## Verify against
- `allowManagedMcpServersOnly` and `allowedMcpServers`: exact semantics and where each is read (confirmed in the managed MCP docs; re-check the schema).
- `strictKnownMarketplaces`: schema and behaviour (see [issue #8](https://github.com/dstaulcu/claude-code-plugin-concepts/issues/8)).
- How Claude Code authenticates to remote MCP servers today: OAuth, static headers, a headers helper, and any client-certificate support (`CLAUDE_CODE_CLIENT_CERT` and `CLAUDE_CODE_CLIENT_KEY` were reported by a third party only).
- Whether a local plugin cache lives under `~/.claude/` and how skills and agents are loaded from it.
- Which parts of the token-exchange flow your identity provider supports (for example OAuth token exchange).

## Sources
- [Managed MCP servers (Claude Code docs)](https://code.claude.com/docs/en/managed-mcp)
- [Settings (Claude Code docs)](https://code.claude.com/docs/en/settings)
- [Manage plugins for your organisation](https://code.claude.com/docs/en/plugins/org)
