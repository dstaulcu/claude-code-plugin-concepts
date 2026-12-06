# Building and testing a plugin

A short loop from an empty folder to something your team can install.

> _Diagram pending: run the prompt ([plugin-dev-loop.prompt.md](../images/building-and-testing/plugin-dev-loop.prompt.md)) in Gemini, store it with `tools/add-image.ps1 -Embed`._

<!-- ![The plugin build loop: edit, run, validate, try in a marketplace, release](../images/building-and-testing/plugin-dev-loop.png) -->

## The loop

1. **Edit.** Create `my-plugin/.claude-plugin/plugin.json` and one component (a skill or a command is a good start). See [Plugin anatomy](01-plugin-anatomy.md).
2. **Run it from source.** `claude --plugin-dir ./my-plugin` loads the plugin for one session with no install step. If a plugin with the same name is already installed from a marketplace, the `--plugin-dir` copy takes precedence for that session. Where you cannot pass the flag, the `CLAUDE_CODE_PLUGIN_DIRS` environment variable accepts absolute paths.
3. **Validate.** `claude plugin validate ./my-plugin` checks JSON syntax, required fields and, for a marketplace, each plugin entry. It catches different problems from an install, so it is a first check, not the last.
4. **Try the real install path.** Put the plugin in a local marketplace folder and add it:
   ```text
   /plugin marketplace add ./my-marketplace
   /plugin install my-plugin@my-marketplace
   ```
   A local path may start with `./`, `../`, `/` or `~`, and can be a folder holding `.claude-plugin/marketplace.json` or the JSON file itself.
5. **Release.** Bump `version` in the manifest, push, and update your team marketplace. See [Marketplaces and distribution](02-marketplaces-distribution.md).

After editing components in a running session, reload plugins instead of restarting (see Verify against for the command).

## What to test

| Component | How |
|---|---|
| Command or skill | Run it, then ask something that should (and should not) trigger it; check the description |
| Hook | Run the script by hand with sample JSON on stdin; check the exit code and stderr |
| Agent | Ask for work that fits its description; check it picked the agent and returned the shape you asked |
| MCP server | `/mcp` shows it connected; call one tool |

## Troubleshooting checklist

- Plugin not listed: is it enabled in `/plugin`? Did validation pass?
- Component missing: component folders must be at the plugin root, not inside `.claude-plugin/`.
- Hook not firing: check the event name, the `matcher`, and that the script is executable and uses `${CLAUDE_PLUGIN_ROOT}`.
- Works locally, fails when installed: the plugin may rely on files outside its folder, which are not copied.

## Verify against
- The current reload command after editing a running plugin (`/reload-plugins` was reported by a third party only).
- Whether `claude plugin validate` checks component files as well as manifests.
- Minimum Claude Code version for folder-of-plugins `--plugin-dir` (reported as v2.1.265 or later).
- The official troubleshooting page for current known issues.

## Sources
- [Create plugins](https://code.claude.com/docs/en/plugins/create)
- [Plugin marketplaces](https://code.claude.com/docs/en/plugin-marketplaces)
- [Plugins troubleshooting](https://code.claude.com/docs/en/plugins/troubleshooting)
