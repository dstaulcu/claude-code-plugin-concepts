# Changelog

Each entry starts with one line for readers, then the technical detail.

## Unreleased

**The repo now has an MIT licence, and the README speaks to two kinds of reader: everyone, then developers.**

- Added an MIT `LICENSE` and a licence note in the README, including a pointer to check Google's terms before reusing the Gemini diagrams elsewhere.
- Removed the README's administrator layer, which did not fit a knowledge base. Its content moved to the developer layer: using a copy of the repo, what the scripts read, write and send, and troubleshooting. The reading path for people who govern Claude Code for a team is unchanged.

## 0.3.0 - 2026-12-08

**The README now guides readers in layers, from everyday users to developers, and the repo has a changelog and a contributing guide.**

- README rewritten in three layers: users, administrators, developers. Each makes sense without the ones below it.
- Image workflow, prompt-writing lessons and publishing checks moved from the README to `CONTRIBUTING.md`, with two lessons added from the enterprise diagrams and a release checklist.
- Added a Mermaid sequence diagram of the image pipeline (README) and the release flow (`CONTRIBUTING.md`).
- Added this changelog.

## 0.2.0 - 2026-12-06

**Adds a guide to running Claude Code plugins across a whole organisation, with two new diagrams.**

- New page `docs/11-enterprise-architecture.md`: a reference pattern for central distribution and authenticated tool calls (gateway, token exchange, policy engine), mapped to Claude Code features, with a verify-against list.
- Two diagrams with their prompts: the enterprise reference architecture and a sequence diagram of how a tool call is authenticated. Both corrected by hand after Gemini would not apply the fix.
- Links to the new page from the README, glossary, governance and MCP pages and the administrator path.
- 13 diagrams in total.

## 0.1.0 - 2026-12-06

**First release: guides for people who use, build and govern Claude Code plugins, with 11 diagrams.**

- Concept guides 00 to 10: glossary, plugin anatomy, marketplaces, lifecycle, agents, skills, commands, hooks, MCP servers, building and testing, governance.
- Reading paths for users, developers and administrators.
- 11 Gemini diagrams, each stored beside the exact prompt that produced it, with a generated gallery and a queue of pending prompts.
- Helper scripts in `tools/`: store an image, rebuild the gallery, rebuild the queue, check for orphan assets.
