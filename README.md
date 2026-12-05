# claude-code-plugin-concepts

A curated set of notes, diagrams and prompts that explain the Claude Code plugin ecosystem to three audiences:

- **Users** who install and run plugins and want to know what they are trusting.
- **Developers** who build, test and distribute plugins and marketplaces.
- **Administrators** who govern which plugins a team may use.

![Claude-Code ecosystem overview: user, developer and administration scopes](images/ecosystem-overview/ecosystem-three-scopes.jpg)

*Prompt: [ecosystem-three-scopes.prompt.md](images/ecosystem-overview/ecosystem-three-scopes.prompt.md)*

## Start here

| If you are... | Read |
|---|---|
| New to the vocabulary | [Glossary](docs/00-glossary.md) |
| A user | [Path for users](docs/paths/for-users.md) |
| A developer | [Path for developers](docs/paths/for-developers.md) |
| An administrator | [Path for administrators](docs/paths/for-administrators.md) |
| Looking for the diagrams | [Gallery](docs/gallery.md) |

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
2. Run the prompt in Gemini and download the PNG.
3. Store it: `pwsh tools/add-image.ps1 -Source <downloaded.png> -Concept <concept-slug> -Name <name>`. This saves it as the current image (`images/<concept-slug>/<name>.png`), moves any previous render to `images/<concept-slug>/history/`, sets `status: done` and `generated:` in the record, and rebuilds the [gallery](docs/gallery.md).
4. Note what you changed on each retry under "Iterations" in the record, and fill in `model`.
5. Embed it in the concept doc with a normal Markdown image link and cite the prompt file.

The [gallery](docs/gallery.md) shows the latest render of every image next to its prompt, with links to earlier versions. `pwsh tools/build-gallery.ps1` regenerates it.

Every image (png, jpg, jpeg or webp) needs a matching `.prompt.md` (same basename). Run `pwsh tools/check-assets.ps1` to find orphans and prompts still waiting for an image.
