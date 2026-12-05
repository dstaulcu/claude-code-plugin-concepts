# claude-code-plugin-concepts

A curated set of notes, diagrams and prompts that explain the Claude Code plugin ecosystem to two audiences:

- **Users** who install and run plugins and want to know what they are trusting.
- **Developers** who build, test and distribute plugins and marketplaces.

- **Administrators** who govern which plugins a team may use.

The repo is the source of truth. A script mirrors it one-way into an Obsidian vault (see [Vault mirror](#vault-mirror)).

![Claude-Code ecosystem overview: user, developer and administration scopes](images/ecosystem-overview/ecosystem-three-scopes.png)

*Prompt: [ecosystem-three-scopes.prompt.md](images/ecosystem-overview/ecosystem-three-scopes.prompt.md)*

## Start here

| If you are... | Read |
|---|---|
| New to the vocabulary | [Glossary](docs/00-glossary.md) |
| A user | [Path for users](docs/paths/for-users.md) |
| A developer | [Path for developers](docs/paths/for-developers.md) |
| An administrator | [Path for administrators](docs/paths/for-administrators.md) |

## Concepts

1. [Plugin anatomy](docs/01-plugin-anatomy.md): what a plugin is made of and how the parts fit.
2. [Marketplaces and distribution](docs/02-marketplaces-distribution.md): how plugins are listed, installed and shared inside a team.
3. [Lifecycle and runtime](docs/03-lifecycle-runtime.md): when hooks fire, how skills trigger, what lands in context.

> Facts here were written from working knowledge of Claude Code. Each concept doc ends with a "Verify against" list; check those against the current official docs before relying on a detail, since the plugin format changes.

## Images and prompts

Diagrams are generated in Gemini and stored with the prompt that made them.

```
images/<concept-slug>/<name>.png          the generated image
images/<concept-slug>/<name>.prompt.md    the exact prompt, model, date, status
prompts/_template.prompt.md               copy this to start a new one
```

Workflow:

1. Copy `prompts/_template.prompt.md` to `images/<concept-slug>/<name>.prompt.md` and write the prompt (or open an existing `status: todo` record).
2. Run the prompt in Gemini. Save the result as `<name>.png` next to the prompt file.
3. Set `status: done`, fill in `model` and `generated`, and note what you changed on each retry under "Iterations".
4. Embed it in the concept doc with a normal Markdown image link and cite the prompt file.

Every `.png` needs a matching `.prompt.md` (same basename) and vice versa; the sync script warns about orphans.

## Vault mirror

```powershell
$env:OBSIDIAN_VAULT_PATH = 'C:\path\to\your\vault'   # or pass -Vault
pwsh tools/sync-to-vault.ps1          # dry run, lists what would change
pwsh tools/sync-to-vault.ps1 -Apply   # write changes
```

It copies `docs/`, `images/` and `prompts/` into `30-Resources/Tools/claude-code-plugin-concepts/` in the vault, skips unchanged files, and never deletes unless you pass `-Prune`. The vault's `readme.md` Tools page is hand-maintained and is never overwritten.
