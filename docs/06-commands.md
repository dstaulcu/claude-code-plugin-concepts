# Commands in depth

A **slash command** is a saved prompt you fire by typing `/name`. In a plugin it is a Markdown file in `commands/`.

## A note on commands and skills

Anthropic's current docs say custom commands have been **merged into skills**: a skill can be invoked with `/skill-name` just like a command. Existing `commands/` files keep working, so both appear in this repo. For new work, prefer a skill with `disable-model-invocation: true` when you want a command-only shortcut, and keep a plain command for a very small saved prompt. Check the current docs for which the project recommends.

## A command file

```markdown
---
description: Summarise the staged changes as a commit message
argument-hint: [style]
allowed-tools: Bash(git diff:*), Bash(git status:*)
model: haiku
---

Look at the staged changes and write a commit message in the "$ARGUMENTS"
style (default: conventional commits). Output only the message.
```

- File name becomes the command: `commands/commit-msg.md` is `/commit-msg`. In a plugin it is namespaced, for example `/my-plugin:commit-msg`.
- **`description`**: shown in autocomplete and used for discovery. Always set it.
- **`argument-hint`**: the hint shown after the command name.
- **`allowed-tools`**: tools the command may use without prompting, optionally narrowed (for example one git subcommand).
- **`model`**: run this command on a specific model.
- **`$ARGUMENTS`**: replaced with whatever the user typed after the command name.

## When to choose a command

| Use a command when... | Not when... |
|---|---|
| You always fire it deliberately | Claude should decide when it applies (use a skill) |
| It is a short, fixed prompt | It needs scripts or long reference files (use a skill) |
| You want one predictable entry point | It must always run automatically (use a hook) |

## Verify against
- Whether `commands/` is still the recommended location, and how it coexists with `skills/`.
- Positional arguments (`$1`, `$2`), inline shell output (`` !`cmd` ``) and file references (`@path`) in command bodies; these were not confirmed.
- The plugin command namespace format.
- The full frontmatter field list.

## Sources
- [Slash commands (Claude Code docs)](https://code.claude.com/docs/en/slash-commands)
- [Skills](https://code.claude.com/docs/en/skills)
- [Plugins reference](https://code.claude.com/docs/en/plugins-reference)
