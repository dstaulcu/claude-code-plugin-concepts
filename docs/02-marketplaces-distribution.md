# Marketplaces and distribution

A **marketplace** is a catalog of plugins. A plugin on its own is just a folder; the marketplace is what makes it discoverable and installable by name.

> _Diagram pending: run the prompt ([marketplace-install-flow.prompt.md](../images/marketplaces-distribution/marketplace-install-flow.prompt.md)) in Gemini, store it with `tools/add-image.ps1`, then uncomment the line below._

<!-- ![From plugin repo to marketplace to installed plugin](../images/marketplaces-distribution/marketplace-install-flow.png) -->

## The marketplace file

A marketplace is a repo (or folder) containing `.claude-plugin/marketplace.json`:

```json
{
  "name": "team-tools",
  "owner": { "name": "Platform Team" },
  "plugins": [
    {
      "name": "my-plugin",
      "source": "./plugins/my-plugin",
      "description": "What it does."
    },
    {
      "name": "external-plugin",
      "source": { "source": "github", "repo": "org/external-plugin" }
    }
  ]
}
```

Each entry names a plugin and a `source`: a relative path inside the marketplace repo, or a pointer to another git repository. One marketplace can hold many plugins, or just point at plugins that live elsewhere.

## User flow

```text
/plugin marketplace add org/team-tools        # register the catalog
/plugin install my-plugin@team-tools          # install one plugin from it
/plugin                                       # browse, enable, disable, update
```

Installing copies the plugin into a local cache and enables it at a chosen scope (user, project, or local). A project can list marketplaces and plugins in its shared settings so teammates are prompted to install them on opening the repo.

## Distribution patterns

| Pattern | Good for | Trade-off |
|---|---|---|
| Public GitHub marketplace | Open-source sharing | Anyone can see it; you own review |
| Private/internal git marketplace | Team or enterprise plugins | Users need repo access; works with a self-hosted git host |
| Plugin inside the project repo | One codebase's workflows | Not reusable elsewhere |
| Local folder marketplace | Developing and testing | Not shared |

## Operating a team marketplace

- **Review before listing.** Plugins can run commands, so treat a marketplace entry as a code-review gate.
- **Pin versions.** Bump `version` in the manifest on each release so users see updates.
- **Document ownership.** Every plugin needs an owner and a contact in its description.
- **Test locally first** by adding the marketplace from a local path before pushing.

## Verify against
- Current `marketplace.json` schema and all supported `source` types.
- Exact `/plugin` subcommands and install scopes.
- How project-level settings pre-register marketplaces, and any managed/enterprise controls for restricting them.
