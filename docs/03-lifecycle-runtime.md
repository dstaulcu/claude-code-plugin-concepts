# Lifecycle and runtime

What happens when a plugin is enabled and a session runs: what loads at start, what is loaded on demand, and when hooks fire.

> _Diagram pending: run the prompt ([hook-lifecycle-timeline.prompt.md](../images/lifecycle-runtime/hook-lifecycle-timeline.prompt.md)) in Gemini, store it with `tools/add-image.ps1`, then uncomment the line below._

<!-- ![Session timeline with hook events and where skills and commands load](../images/lifecycle-runtime/hook-lifecycle-timeline.png) -->

## What loads when

| Stage | What happens |
|---|---|
| Session start | Enabled plugins are discovered. Skill and command **names and descriptions** are made available; skill bodies are not read yet. MCP servers start. `SessionStart` hooks run. |
| User sends a prompt | `UserPromptSubmit` hooks run. Claude decides whether a skill's description matches the task. |
| Skill matches | The full `SKILL.md` is loaded into context, and any referenced files are read only if needed. |
| Command typed | The command's Markdown becomes the prompt, with arguments substituted. |
| Tool call | `PreToolUse` hooks may allow, deny or modify; the tool runs; `PostToolUse` hooks run. |
| Subagent finishes | `SubagentStop` hooks run. |
| Claude finishes responding | `Stop` hooks run and can ask Claude to continue. |
| Session ends | `SessionEnd` hooks run. |

This is why a skill's `description` matters so much: it is the only part always in context, and it decides whether the rest is ever loaded.

## Hook events

Common events: `SessionStart`, `UserPromptSubmit`, `PreToolUse`, `PostToolUse`, `Notification`, `Stop`, `SubagentStop`, `PreCompact`, `SessionEnd`.

A hook is a shell command that receives event details as JSON on stdin. It communicates back with its exit code and optional JSON on stdout:

- exit `0`: success; stdout can add context (for `SessionStart` and `UserPromptSubmit`, it is injected into the conversation).
- exit `2`: blocking error; stderr is fed back to Claude (for example, deny a tool call).
- other non-zero: non-blocking error, shown to the user.

`matcher` on tool events selects which tools trigger the hook, for example `Bash` or `Write|Edit`.

## Permissions and trust

- Hooks and MCP servers run with **your** user permissions. A plugin you install can execute code.
- Tool permission rules (allow/ask/deny) still apply to the tools Claude calls, including MCP tools the plugin adds.
- A command can restrict its own tools with `allowed-tools` frontmatter; a subagent has its own tool list.
- Prefer reading a plugin's `hooks.json`, `.mcp.json` and scripts before enabling it.

## Debugging

- Use the `/plugin` view to confirm the plugin is enabled and see load errors.
- Run Claude Code with debug output to see hook execution and results.
- Test a hook script by hand, feeding it sample JSON on stdin.

## Verify against
- Current list of hook events and their input/output JSON fields.
- Exact exit-code semantics per event.
- Skill loading behaviour (progressive disclosure) and any size limits.
- Debug flags and the `/plugin` diagnostics available today.
