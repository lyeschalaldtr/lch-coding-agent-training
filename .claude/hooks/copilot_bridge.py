"""Run the Copilot hook scripts from .github/hooks/ under Claude Code.

The scripts already read Claude Code's input (`tool_name`, `tool_input`).
Only their output differs: Copilot reads top-level `permissionDecision` and
`additionalContext`, Claude Code reads them inside `hookSpecificOutput`.
This adapter passes the payload through unchanged and translates the output.
It does not add, remove, or change any rule.
"""

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SCRIPTS = {
    "pre": ("PreToolUse", ROOT / ".github" / "hooks" / "pre_tool_use_security.py"),
    "post": ("PostToolUse", ROOT / ".github" / "hooks" / "dbt_post_tool_use.py"),
}


def emit(event_name, fields):
    print(json.dumps({"hookSpecificOutput": {"hookEventName": event_name, **fields}}))


def fail(event_name, reason):
    # A security check that cannot run must not let the tool call through.
    if event_name == "PreToolUse":
        emit(event_name, {"permissionDecision": "deny", "permissionDecisionReason": reason})
    else:
        emit(event_name, {"additionalContext": reason})


def main():
    event_name, script = SCRIPTS[sys.argv[1]]
    payload = sys.stdin.buffer.read()
    try:
        result = subprocess.run(
            [sys.executable, str(script)],
            input=payload,
            capture_output=True,
            cwd=ROOT,
            timeout=110,
            check=False,
        )
        output = json.loads(result.stdout.decode("utf-8") or "{}")
    except (OSError, subprocess.TimeoutExpired, json.JSONDecodeError, UnicodeDecodeError) as error:
        fail(event_name, f"{script.name} could not be verified ({error}); the operation is blocked.")
        return

    if not isinstance(output, dict):
        fail(event_name, f"{script.name} returned an unexpected output; the operation is blocked.")
        return

    if event_name == "PreToolUse" and output.get("permissionDecision"):
        emit(
            event_name,
            {
                "permissionDecision": output["permissionDecision"],
                "permissionDecisionReason": output.get("permissionDecisionReason", ""),
            },
        )
    elif event_name == "PostToolUse" and output.get("additionalContext"):
        emit(event_name, {"additionalContext": output["additionalContext"]})
    else:
        print("{}")


if __name__ == "__main__":
    main()
