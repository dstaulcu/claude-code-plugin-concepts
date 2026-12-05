# Path for developers

You build plugins and marketplaces. Goal: ship something small, safe and installable.

1. [Glossary](../00-glossary.md)
2. [Plugin anatomy](../01-plugin-anatomy.md): layout, manifest, which component to choose.
3. [Lifecycle](../03-lifecycle-runtime.md): hook events, exit codes, how skills load.
4. [Marketplaces](../02-marketplaces-distribution.md): publish and version.

## Build loop
1. Create `my-plugin/.claude-plugin/plugin.json` and one component (start with a command or a skill).
2. Add it to a local marketplace folder and install from the local path.
3. Exercise it in a session; test hook scripts by hand with sample JSON on stdin.
4. Bump `version`, push, and add it to the team marketplace.

## Habits
- Make plugins self-contained; use `${CLAUDE_PLUGIN_ROOT}` for paths.
- Write skill descriptions that say when to use the skill; that is what triggers it.
- Prefer hooks for must-happen behaviour, skills for know-how.
- Keep secrets out of the repo and out of manifests.
