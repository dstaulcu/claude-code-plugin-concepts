# Hooks in depth

A **hook** is a command (or other handler) that Claude Code runs automatically on a lifecycle event. Unlike a prompt, it is deterministic: if the event happens, the hook runs. For where events sit in a session, see [Lifecycle and runtime](03-lifecycle-runtime.md).

> _Diagram pending: run the prompt ([hook-exit-codes.prompt.md](../images/hooks/hook-exit-codes.prompt.md)) in Gemini, store it with `tools/add-image.ps1 -Embed`._

<!-- ![What a hook's exit code does: success, blocking error, or non-blocking error](../images/hooks/hook-exit-codes.png) -->

## Defining a hook in a plugin

`hooks/hooks.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          { "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/scripts/check-command.sh" }
        ]
      }
    ]
  }
}
```

- The event name is the key; each entry has an optional **`matcher`** (for tool events, a tool name or pattern such as `Bash` or `Write|Edit`) and a list of handlers.
- Use **`${CLAUDE_PLUGIN_ROOT}`** for script paths so they work wherever the plugin is installed.
- Command hooks receive the event details as JSON on **stdin**.
- The reference also describes other handler kinds (prompt, HTTP and MCP-tool hooks) and async hooks; check it before relying on them.

## Events

Common events: `SessionStart`, `UserPromptSubmit`, `PreToolUse`, `PostToolUse`, `Notification`, `Stop`, `SubagentStop`, `PreCompact`, `SessionEnd`. The full list has grown well beyond these, so treat this as a starting set and read the current reference.

## Exit codes

| Exit code | Meaning |
|---|---|
| `0` | Success. For some events (such as `SessionStart` and `UserPromptSubmit`) stdout is added to the conversation as context. |
| `2` | **Blocking error.** stderr is fed back to Claude. On `PreToolUse` this **blocks the tool call**. |
| Any other non-zero | Non-blocking error. stderr is shown to the user and execution continues. |

Exit `2` behaves differently per event. On `PostToolUse` the tool has already run, so it cannot be undone; the stderr goes to Claude as feedback.

## JSON output (finer control)

Instead of only an exit code, a hook can print JSON to stdout. For `PreToolUse`, the decision lives under `hookSpecificOutput`:

```json
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "deny",
    "permissionDecisionReason": "Destructive command blocked by policy"
  }
}
```

Older top-level `decision`/`reason` fields are being replaced by the `hookSpecificOutput` form for `PreToolUse`; `PostToolUse` can still return a top-level `"decision": "block"` with a reason that is fed back to Claude.

## Common uses

| Goal | Event | Handler |
|---|---|---|
| Block dangerous commands | `PreToolUse` on `Bash` | Script that exits 2 or returns a deny decision |
| Auto-format after edits | `PostToolUse` on `Write` or `Edit` | Formatter script |
| Inject project context at start | `SessionStart` | Script that prints context |
| Nudge before stopping | `Stop` | Script that can ask Claude to continue |

## Pitfalls

- A hook runs with **your** permissions; read third-party hooks before enabling them.
- Keep hooks fast; they sit in the path of every matching event.
- Exit `2` on the wrong event does not do what you expect; check the per-event behaviour.
- Test a hook by hand, feeding it sample JSON on stdin.
- Hooks in a plugin's agent files are ignored; define them in `hooks/hooks.json` instead (see [Agents in depth](04-agents.md)).

## Verify against
- The complete current event list and each event's input and output JSON.
- Exit-code behaviour per event, including `PreCompact` and permission-request events, where sources disagreed.
- Handler types beyond `command`, and async hooks.
- The exact `hookSpecificOutput` fields per event.

## Sources
- [Hooks reference (Claude Code docs)](https://code.claude.com/docs/en/hooks)
- [Hooks guide](https://code.claude.com/docs/en/hooks-guide)
- [Plugins reference](https://code.claude.com/docs/en/plugins-reference)
