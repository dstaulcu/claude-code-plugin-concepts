# claude-code-plugin-concepts

A curated set of notes, diagrams and prompts that explain the Claude Code plugin ecosystem to three audiences:

- **Users** who install and run plugins and want to know what they are trusting.
- **Developers** who build, test and distribute plugins and marketplaces.
- **Administrators** who govern which plugins a team may use.

![Claude-Code ecosystem overview: user, developer and administration scopes](images/ecosystem-overview/ecosystem-three-scopes.png)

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
4. [Agents in depth](docs/04-agents.md): subagent files, plugin restrictions, delegation, and agent vs skill vs command vs hook.
5. [Skills in depth](docs/05-skills.md): progressive disclosure, frontmatter, writing a skill that triggers.
6. [Commands in depth](docs/06-commands.md): saved prompts, arguments, and how commands relate to skills.
7. [Hooks in depth](docs/07-hooks.md): defining hooks, exit codes, JSON decisions, pitfalls.
8. [MCP servers in depth](docs/08-mcp-servers.md): bundling a server in a plugin, safety, MCP vs the other components.
9. [Building and testing](docs/09-building-and-testing.md): the build loop, local testing, troubleshooting.
10. [Governance and security](docs/10-governance-and-security.md): managed settings, marketplace control, a listing review checklist.
11. [Enterprise architecture](docs/11-enterprise-architecture.md): a reference pattern for central distribution and authenticated tool calls.

> Facts here were written from working knowledge of Claude Code. Each concept doc ends with a "Verify against" list; check those against the current official docs before relying on a detail, since the plugin format changes.

## Images and prompts

Diagrams are generated in Gemini and stored with the prompt that made them.

```
images/<concept-slug>/<name>.png          the generated image (png, jpg, jpeg or webp)
images/<concept-slug>/<name>.prompt.md    the exact prompt, model, date, status
prompts/_template.prompt.md               copy this to start a new one
```

Workflow:

1. Copy `prompts/_template.prompt.md` to `images/<concept-slug>/<name>.prompt.md` and write the prompt (or open an existing `status: todo` record).
2. Run the prompt in Gemini and download the image.
3. Check the render against the record's "Must contain" list and the [checks before publishing](#check-before-publishing). Do not store a render that fails them.
4. Store it: `pwsh tools/add-image.ps1 -Source <downloaded file> -Concept <concept-slug> -Name <name> -Embed`. This saves it as the current image (png, jpg, jpeg or webp; the format is kept), moves any previous render to `images/<concept-slug>/history/`, sets `status: done` and `generated:` in the record, rebuilds the [gallery](docs/gallery.md), and (with `-Embed`) turns the "Diagram pending" note in the doc named by `used_in` into the real embed.
5. Note what you changed on each retry under "Iterations" in the record, and fill in `model`.
6. Commit and push. Put `Closes #<issue>` in the commit message to close the matching issue on push (GitHub can take a few seconds to register it).

Pending renders are listed in order, with prompts, in [prompts/queue.md](prompts/queue.md) (`pwsh tools/build-queue.ps1` regenerates it).

The [gallery](docs/gallery.md) shows the latest render of every image next to its prompt, with links to earlier versions. `pwsh tools/build-gallery.ps1` regenerates it.

Every image (png, jpg, jpeg or webp) needs a matching `.prompt.md` (same basename). Run `pwsh tools/check-assets.ps1` to find orphans and prompts still waiting for an image.

## Writing a good image prompt

Lessons from the first four renders (issues #1 to #7):

- **Go card by card.** List every card or milestone with its exact text in quotes, in order. The marketplaces infographic and the lifecycle timeline both came out right on the first run this way.
- **State counts and number the items.** "Exactly five cards, each appearing once." A looser prompt produced six cards with one duplicated.
- **Always add "No logos or brand marks anywhere. No text other than what is quoted."** Gemini added a logo-like icon beside a title that nobody asked for.
- **Keep text short.** Short quoted strings render reliably. Long command lines and long captions garble (a terminal window, a wrapped sentence). Two short terminal lines is a good limit.
- **Say the aspect ratio.** "16:9, wide landscape." Without it, one re-run came back portrait and rebuilt the whole layout.
- **Reuse one palette** (slate blue, sage green, warm gray on warm off-white) so the set looks consistent.
- **Prefer a small follow-up in the same chat** to a fresh run, but name exactly what to keep and what to change. A follow-up can fix the flagged error and drop or break something else (the plugin anatomy retry lost its manifest box).
- **Stop iterating text.** Each Gemini text-fix pass fixed some words and broke others. If the only remaining defect is a small artifact in an otherwise clean render, fix it deterministically (for example paint it out) and record it as a manual edit in the prompt record's Iterations.

## Check before publishing

Before running `tools/add-image.ps1`, check the render for:

- [ ] the right number of cards or items, none duplicated
- [ ] every word spelled exactly as quoted in the prompt (read it, do not skim), no stray punctuation
- [ ] no logos or brand marks, no extra text
- [ ] the aspect ratio and layout match the other diagrams
- [ ] the items in the record's "Must contain" list
