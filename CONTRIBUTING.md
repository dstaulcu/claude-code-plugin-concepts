# Contributing

This repo is a set of guides plus the Gemini diagrams and exact prompts that illustrate them. This page covers adding a diagram, writing a good prompt, and cutting a release. For what the repo is, see the [README](README.md).

## Adding or replacing a diagram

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

Two more from the enterprise diagrams:

- **Ask for structure, not just labels.** A prompt that lists labelled cards gets labelled cards. To show a flow, ask for a sequence diagram, a boundary or labelled arrows, and say what moves along them.
- **A same-chat fix can come back unchanged.** Gemini twice returned an image identical in content to the one it was asked to fix. Compare the result; if nothing changed, edit the pixels instead and record it.

## Check before publishing

Before running `tools/add-image.ps1`, check the render for:

- [ ] the right number of cards or items, none duplicated
- [ ] every word spelled exactly as quoted in the prompt (read it, do not skim), no stray punctuation
- [ ] no logos or brand marks, no extra text
- [ ] the aspect ratio and layout match the other diagrams
- [ ] the items in the record's "Must contain" list

## Writing and checking guides

- Each concept guide ends with **Verify against** (facts not yet confirmed in the official docs) and **Sources**. Keep both current. Do not state an unconfirmed detail as fact.
- Keep internal hostnames, credentials and personal details out of the repo. It is public.
- Link with relative paths. There is no automated link check yet ([issue #13](https://github.com/dstaulcu/claude-code-plugin-concepts/issues/13)).

## Releasing

Releases are GitHub releases cut from `main`. Tags are the plain version number (`0.1.0`, `0.2.0`), with no `v` prefix.

At each release:

1. List what changed since the last tag: `git log <last tag>..HEAD --oneline`.
2. Compare the repo description, the [README](README.md) and its diagrams against those changes. Fix anything that is now wrong or missing.
3. Add a [CHANGELOG](CHANGELOG.md) entry. Start with one line a non-developer can read, then the technical detail.
4. Open a pull request with the changes. Put the proposed repo description in the PR body, because it is set in the GitHub settings, not in a file.
5. After the merge, create the release: `gh release create <version> --target main --title "<version>: <summary>" --notes-file <notes>`.

```mermaid
sequenceDiagram
    actor Maintainer
    participant Claude as Claude Code
    participant GitHub
    Maintainer->>Claude: prepare release
    Claude->>GitHub: list commits since the last tag
    Claude->>Claude: compare description, README and diagrams with the changes
    Claude->>Claude: update docs and add CHANGELOG entry
    Claude->>GitHub: open pull request with proposed description
    Claude-->>Maintainer: PR link and list of open questions
    Maintainer->>GitHub: review and merge
    Maintainer->>GitHub: set the About description
    Maintainer->>GitHub: create the release
```
