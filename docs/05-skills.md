# Skills in depth

A **skill** is a folder of instructions (and optionally scripts and reference files) that Claude loads when a task calls for it. It is the main way to give Claude reusable know-how without spending context on it all the time.

> _Diagram pending: run the prompt ([skill-progressive-disclosure.prompt.md](../images/skills/skill-progressive-disclosure.prompt.md)) in Gemini, store it with `tools/add-image.ps1 -Embed`._

<!-- ![A skill loads in three levels: description always, body when matched, files only if referenced](../images/skills/skill-progressive-disclosure.png) -->

## Layout

```
skills/
  pdf-extract/
    SKILL.md            entry point: frontmatter + instructions
    reference/forms.md  optional detail, read only when needed
    scripts/extract.py  optional script Claude can run
```

In a plugin, skills live at `skills/<skill-name>/SKILL.md`, and appear namespaced as `plugin-name:skill-name` so they do not clash with skills from other scopes.

## How a skill loads (progressive disclosure)

| Level | What is in context | When |
|---|---|---|
| 1 | The skill's `name` and `description` only (roughly a hundred words) | Always, for every enabled skill |
| 2 | The body of `SKILL.md` | When Claude decides the task matches the description, or you invoke it |
| 3 | Files the body points to (references, scripts) | Only when Claude follows the pointer |

This is why you can install many skills cheaply, and why the **`description` is the most important line you write**: if it does not say what the skill does and when to use it, the skill is never loaded.

## Frontmatter you will use

```markdown
---
name: pdf-extract
description: Extract text and tables from PDF files. Use when the user mentions PDFs or forms.
disable-model-invocation: false
allowed-tools: Read, Grep, Glob
---
```

- **`name`, `description`**: identify the skill and drive triggering.
- **`disable-model-invocation: true`**: Claude will not load the skill on its own; it runs only when the user types `/skill-name`. Use it for workflows with side effects (deploy, commit, send).
- **`allowed-tools`**: tools the skill may use without prompting while active. Sources disagree on whether this *restricts* other tools or only *pre-approves* these; see Verify against.

## Skill, command, agent or hook?

See the decision table in [Agents in depth](04-agents.md#agent-skill-command-or-hook). In short: a skill is knowledge loaded into the **main** context when relevant; an agent is a separate context; a hook is deterministic code.

## Writing a good skill

- **Description first**: what it does, then "Use when ...". Name the words a user would actually say.
- **Keep `SKILL.md` short.** Put long tables, schemas and examples in `reference/` files and link to them.
- **Use scripts for exact work** (parsing, validating, converting) so Claude runs code instead of re-deriving it.
- **One topic per skill.** Several narrow skills trigger more precisely than one broad one.
- **Gate side effects** with `disable-model-invocation: true`.

## Verify against
- Exact frontmatter fields and their meaning, especially `allowed-tools` (restricts vs pre-approves) and `context`.
- A reported issue where a `disable-model-invocation` skill can be refused through the Skill tool even when the user typed the slash command.
- Current guidance on `SKILL.md` size.
- How custom commands relate to skills now (see [Commands](06-commands.md)).

## Sources
- [Skills (Claude Code docs)](https://code.claude.com/docs/en/skills)
- [Plugins reference](https://code.claude.com/docs/en/plugins-reference)
- [Reported issue on disable-model-invocation](https://github.com/anthropics/claude-code/issues/26251)
