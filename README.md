# Claude Code plugin concepts

Plain-language guides and diagrams that explain how Claude Code plugins work, and how to use, build and govern them.

![Claude-Code ecosystem overview: user, developer and administration scopes](images/ecosystem-overview/ecosystem-three-scopes.png)

*Prompt: [ecosystem-three-scopes.prompt.md](images/ecosystem-overview/ecosystem-three-scopes.prompt.md)*

---

## For everyone: what this is

**Claude Code** is Anthropic's AI coding assistant. A **plugin** is an add-on that gives it new abilities, such as extra commands, specialist helpers, or connections to other tools. This repo explains how plugins fit together, so you know what you are installing and what it can do.

### What it does for you

- Explains what a plugin is made of, in words you can follow without a coding background.
- Shows how plugins are found, installed and shared inside a team.
- Shows when each part of a plugin runs, and what it can touch on your computer.
- Gives you 13 labelled diagrams, so you can see each idea at a glance.
- Tells you how to check any fact against the official documentation.

### Get started

1. Read the [Glossary](docs/00-glossary.md). It takes about five minutes and explains every term.
2. Pick the path that matches you:

| If you are... | Read |
|---|---|
| Using plugins | [Path for users](docs/paths/for-users.md) |
| Deciding which plugins a team may use | [Path for administrators](docs/paths/for-administrators.md) |
| Building plugins | [Path for developers](docs/paths/for-developers.md) |
| Looking for pictures | [Gallery](docs/gallery.md) |

There is nothing to install. You can read everything on GitHub.

> **Check the facts.** These pages were written from working knowledge of Claude Code, and the plugin format changes. Each page ends with a "Verify against" list. Check those items against the official documentation before relying on a detail.

### The guides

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

---

## For administrators

Two kinds of administrator use this repo. Both are covered here.

**If you govern Claude Code for a team**, start with the [path for administrators](docs/paths/for-administrators.md), then [Governance and security](docs/10-governance-and-security.md) and [Enterprise architecture](docs/11-enterprise-architecture.md). Those pages cover managed settings, which marketplaces to allow, and a checklist for approving a plugin. Several details there are marked unverified; see the open issues whose titles start with "Verify" before you write policy from them.

**If you keep a copy of this repo**, this is what you need to know.

### Install, update and remove

| Task | Command |
|---|---|
| Get a copy | `git clone https://github.com/dstaulcu/claude-code-plugin-concepts.git` |
| Update | `git pull` inside the folder |
| Remove | Delete the folder. Nothing is installed anywhere else. |

The helper scripts in `tools/` need PowerShell 7 (`pwsh`). Reading the guides does not.

### Settings and defaults

There are no settings and no configuration files. The scripts take their options on the command line and do nothing until you run them. Nothing runs on its own.

### What it reads, writes and sends

- **Guides and diagrams:** read-only files.
- **Scripts:** read the image file you point them at, and write only inside the repo folder: `images/`, the prompt records, `docs/gallery.md`, `prompts/queue.md`, and the guide named in a prompt record.
- **Network:** the scripts make no network calls and do not run `git`. Nothing leaves your computer.
- **Images** are made in Gemini by a person, outside this repo. The prompts are stored here in plain text, so never put secrets or internal names in a prompt.

### Troubleshooting

| Problem | Likely cause and fix |
|---|---|
| A picture does not show on GitHub | The image file is missing or the extension in the link is wrong. Run `pwsh tools/check-assets.ps1`. |
| A guide still says "Diagram pending" | The image is not stored yet. Run the command in [prompts/queue.md](prompts/queue.md) with `-Embed`. |
| `pwsh` is not found | Install PowerShell 7. The scripts will not run on Windows PowerShell 5. |
| A link is broken | Links are relative paths. Check the file name and folder; there is no automated link check yet ([issue #13](https://github.com/dstaulcu/claude-code-plugin-concepts/issues/13)). |
| A fact looks wrong or out of date | Compare it with the official documentation and open an issue. Each guide lists what to verify. |

---

## For developers

### How it works

Every diagram is generated in Gemini and stored beside the exact prompt that made it. A script files the image, archives the old one and updates the guide that shows it.

```mermaid
sequenceDiagram
    actor Maintainer
    participant Gemini
    participant add as add-image.ps1
    participant gallery as build-gallery.ps1
    participant GitHub
    Maintainer->>Gemini: run the prompt from the prompt record
    Gemini-->>Maintainer: rendered image
    Maintainer->>Maintainer: check it against the Must contain list
    Maintainer->>add: Source, Concept, Name, Embed
    add->>add: move current image to history
    add->>add: copy new image, set status done and date
    add->>gallery: rebuild docs/gallery.md
    add->>add: swap Diagram pending note for the embed
    Maintainer->>GitHub: commit and push with Closes issue
    GitHub-->>Maintainer: issue closed
```

The full workflow, the checks before publishing, and what we learned about writing prompts are in [CONTRIBUTING.md](CONTRIBUTING.md).

### Repo layout

```
README.md                                   this page
CONTRIBUTING.md                             image workflow, prompt-writing lessons, release process
CHANGELOG.md                                what changed in each release
docs/00-glossary.md ... 11-enterprise-architecture.md   the guides
docs/paths/                                 reading paths for users, developers, administrators
docs/gallery.md                             generated: latest render of every image with its prompt
images/<concept>/<name>.png|jpg|jpeg|webp   the current image
images/<concept>/<name>.prompt.md           the exact prompt, model, date, checklist, iterations
images/<concept>/history/                   earlier renders
prompts/_template.prompt.md                 copy this to start a new prompt record
prompts/queue.md                            generated: prompts still waiting for an image
tools/                                      PowerShell 7 helper scripts
```

### Build and test

There is no build and there are no automated tests yet. These commands keep the generated files and assets consistent:

| Command | What it does |
|---|---|
| `pwsh tools/add-image.ps1 -Source FILE -Concept C -Name N -Embed` | Stores a render and updates the record, gallery and guide |
| `pwsh tools/build-gallery.ps1` | Regenerates `docs/gallery.md` |
| `pwsh tools/build-queue.ps1` | Regenerates `prompts/queue.md` |
| `pwsh tools/check-assets.ps1` | Lists images without a prompt record, and prompts without an image |

### Release process

Releases are GitHub releases cut from `main`, tagged with the plain version number (`0.1.0`, `0.2.0`) and a short title. Before each one, compare the repo description, this README, the diagrams and the [CHANGELOG](CHANGELOG.md) with what changed since the last tag. The steps are in [CONTRIBUTING.md](CONTRIBUTING.md#releasing).
