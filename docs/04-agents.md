# Agents (subagents) in depth

A **subagent** is a specialist that Claude delegates a task to. It runs in its own context window with its own system prompt and its own tool list, does the work, and hands a result back to the main conversation. In a plugin, subagents are Markdown files in `agents/`.

> _Diagram pending: run the prompt ([subagent-delegation.prompt.md](../images/agents/subagent-delegation.prompt.md)) in Gemini, store it with `tools/add-image.ps1 -Embed`._

<!-- ![Main conversation delegates a task to a subagent with its own context and tools, and gets a summary back](../images/agents/subagent-delegation.png) -->

## Why use one

- **Keeps the main context clean.** The subagent can read dozens of files or run noisy commands; only its final answer returns.
- **Restricts what it can do.** Give a reviewer read-only tools, and it cannot edit.
- **Packages a repeatable specialist.** One file captures the role, the instructions and the tool list, and it ships with the plugin.

## Anatomy of an agent file

```markdown
---
name: code-reviewer
description: Reviews a diff for bugs and risky changes. Use proactively after code is written or changed.
tools: Read, Grep, Glob
model: sonnet
---

You are a careful code reviewer. Given a change, read the touched files and
report correctness problems first, then risks, then nits. Cite file and line.
Do not edit anything. Finish with a short, ranked summary.
```

- The frontmatter configures the agent; the Markdown body is its **system prompt**.
- **`name`** and **`description`** are the two required fields.
- **`description`** is what Claude reads to decide when to delegate, so write it as "what it does and when to use it". Phrases such as "use proactively" nudge automatic delegation.
- **`tools`**: an allowlist. Omit it and the agent inherits the tools available to subagents. A `disallowedTools` field removes specific tools instead.
- **`model`**: `sonnet`, `opus`, `haiku`, a full model ID, or `inherit` (the default). A cheaper, faster model suits narrow tasks.
- Other optional fields exist (for example `maxTurns`, `skills`, `memory`, `effort`, `background`, `isolation`). The list changes, so check the official reference rather than copying one from here.

## What is different inside a plugin

Plugins can ship agents in `agents/`, and the plugin loader treats them more strictly than a standalone agent in `.claude/agents/`:

| Behaviour | Standalone agent | Plugin agent |
|---|---|---|
| Name shown | `code-reviewer` | Scoped: `my-plugin:code-reviewer` |
| `hooks` in frontmatter | Supported | **Ignored** (security) |
| `mcpServers` in frontmatter | Supported | **Ignored** (security) |
| `permissionMode` in frontmatter | Supported | **Ignored** (security) |
| `isolation` | Supported | Only the value `worktree` |

If an agent needs hooks or an MCP server, define them at the **plugin level** (`hooks/hooks.json`, `.mcp.json`) instead; see [Plugin anatomy](01-plugin-anatomy.md).

You can invoke a plugin agent by naming it (for example `@agent-my-plugin:code-reviewer`), or let Claude pick it from the description.

## How a delegation runs

1. The main conversation decides a task fits an agent (from its `description`, or because you asked).
2. Claude hands it a task prompt. The subagent starts with a fresh context: it does **not** see the earlier conversation, only that prompt and its own system prompt. Put everything it needs in the task.
3. It works within its tool list, using its own context window.
4. It returns a final message. That message, not its working notes, is what the main conversation receives.

Hooks still apply around its tool calls (see [Lifecycle](03-lifecycle-runtime.md)); a `SubagentStop` event fires when it finishes.

## Agent, skill, command or hook?

| You want... | Use | Because |
|---|---|---|
| Noisy or parallel work kept out of the main context | **Agent** | Separate context, returns a summary |
| A tool-restricted role (reviewer, researcher) | **Agent** | Own `tools` allowlist |
| Know-how Claude should load when relevant | **Skill** | Loaded into the main context on demand |
| A shortcut you fire explicitly | **Command** | You type `/name` |
| Something that must always happen | **Hook** | Deterministic, no model judgement |

## Writing a good agent

- **One job each.** "Security reviewer" beats "general helper".
- **Minimal tools.** Start read-only and add tools only when needed.
- **A specific `description`.** If Claude never delegates to your agent, the description is almost always the reason.
- **Say what to return.** Tell the agent the shape of its final message (ranked findings, a yes/no with evidence), since that is all the caller sees.
- **Do not assume shared context.** Tell it where files are and what the task is; it cannot see your conversation.

## Verify against
- Full current frontmatter field list, and which are required (`name` and `description` per the docs reviewed).
- Plugin-agent restrictions: confirm `hooks`, `mcpServers` and `permissionMode` are ignored, and that `isolation` only accepts `worktree`.
- Whether agent files may live in subfolders of `agents/`, and how that changes the scoped name (a translated docs page says `my-plugin:review:security`; confirm in the English reference).
- Whether a subagent can itself delegate to another subagent (generally not; confirm).
- The invocation syntax for plugin agents (`@agent-<plugin>:<agent>`).
- That hooks fire around a subagent's tool calls and that `SubagentStop` fires when it finishes.

## Sources
- [Subagents (Claude Code docs)](https://code.claude.com/docs/en/sub-agents)
- [Plugins reference (Claude Code docs)](https://code.claude.com/docs/en/plugins-reference)
