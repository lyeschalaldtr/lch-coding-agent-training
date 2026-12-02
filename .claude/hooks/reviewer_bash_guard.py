"""PreToolUse guard for the read-only data-reviewer subagent.

The reviewer may run shell commands only to read the pull request, its diff,
commits, and board issues. Anything else, including command chaining,
redirection, and substitution, is denied.
"""

import json
import re
import sys

ALLOWED = re.compile(
    r"^\s*(?:"
    r"git\s+(?:diff|log|show|status|branch|rev-parse|merge-base)\b"
    r"|gh\s+pr\s+(?:diff|view|checks|list)\b"
    r"|gh\s+issue\s+(?:view|list)\b"
    r")"
)
SHELL_META = re.compile(r"[;&|<>`\r\n]|\$\(")
WRITE_FLAGS = re.compile(r"(?i)(?:--output\b|--ext-diff\b|\s-o\s)")


def deny(reason):
    print(
        json.dumps(
            {
                "hookSpecificOutput": {
                    "hookEventName": "PreToolUse",
                    "permissionDecision": "deny",
                    "permissionDecisionReason": reason,
                }
            }
        )
    )


def main():
    try:
        event = json.loads(sys.stdin.read() or "{}")
        command = str(event.get("tool_input", {}).get("command", ""))
    except Exception:
        deny("The reviewer command could not be verified; it is blocked.")
        return

    if SHELL_META.search(command) or WRITE_FLAGS.search(command) or not ALLOWED.match(command):
        deny(
            "The data reviewer is read-only: only single git diff/log/show/status and "
            "gh pr diff/view/checks, gh issue view/list commands are allowed."
        )
    else:
        print("{}")


if __name__ == "__main__":
    main()
