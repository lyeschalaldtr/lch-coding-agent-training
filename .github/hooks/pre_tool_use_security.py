import json
import re
import sys


PATH_KEYS = {"file", "filename", "file_name", "filepath", "file_path", "path", "uri"}
SECRET_PATH = re.compile(
    r"(?i)(?:^|[\s\"'=:/\\])(?:\.env(?:\.[A-Za-z0-9_-]+)*|\.envrc|profiles\.ya?ml)(?=$|[\s\"',;/:\\])"
)
TRAINER_PATH = re.compile(r"(?i)(?:^|[\s\"'=:/\\])trainer(?:[/\\]|(?=$|[\s\"']))")
FULL_REFRESH = re.compile(r"(?i)(?:^|\s)--full-refresh\b")
DESTRUCTIVE_SQL = re.compile(
    r"(?i)\b(?:drop\s+(?:table|schema|database|warehouse|stage|file\s+format|integration|user|role|view|function|procedure|pipe|task|stream|sequence)|truncate(?:\s+table)?|delete\s+from|remove\s+@)\b"
)
DESTRUCTIVE_SHELL = re.compile(r"(?i)(?:\brm\s+-rf\b|\bremove-item\b[^\r\n]*(?:-recurse|-force))")
DBT_COMMAND = re.compile(r"(?i)\bdbt(?:\.exe)?\b")
DBT_TARGET = re.compile(r"(?i)(?:--target(?:=|\s+)|-t\s+)([^\s\"']+)")
DBT_TARGET_FLAG = re.compile(r"(?i)(?:--target|-t)(?:\s|=|$)")


def deny(reason):
    print(
        json.dumps(
            {
                "permissionDecision": "deny",
                "permissionDecisionReason": reason,
            }
        )
    )


def collect_inputs(value, strings, paths):
    if isinstance(value, dict):
        for key, child in value.items():
            if key.lower() in PATH_KEYS and isinstance(child, str):
                paths.append(child)
            collect_inputs(child, strings, paths)
    elif isinstance(value, list):
        for child in value:
            collect_inputs(child, strings, paths)
    elif isinstance(value, str):
        strings.append(value)
        if value.lstrip().startswith(("{", "[")):
            try:
                collect_inputs(json.loads(value), strings, paths)
            except json.JSONDecodeError:
                pass


def get_risk(event):
    strings = []
    paths = []
    collect_inputs(event.get("toolArgs", event.get("tool_input", {})), strings, paths)
    inspected = strings + paths

    if any(SECRET_PATH.search(value) for value in inspected):
        return "Access to secret or credential configuration files is blocked. Do not print or expose their contents."
    if any(TRAINER_PATH.search(value) for value in inspected):
        return "Access to the reserved trainer/ directory is blocked."
    if any(FULL_REFRESH.search(value) for value in strings):
        return "dbt --full-refresh is blocked because it can rebuild the full target."
    if any(DESTRUCTIVE_SQL.search(value) or DESTRUCTIVE_SHELL.search(value) for value in strings):
        return "Destructive SQL or shell operations are blocked."

    for value in strings:
        if not DBT_COMMAND.search(value):
            continue
        target = DBT_TARGET.search(value)
        if target and target.group(1).lower() != "dev":
            return "dbt commands may target only the dev environment."
        if not target and DBT_TARGET_FLAG.search(value):
            return "The dbt target could not be verified; specify --target dev."

    return None


def main():
    try:
        event = json.loads(sys.stdin.read() or "{}")
        if not isinstance(event, dict):
            deny("The tool request could not be verified; the operation is blocked.")
            return

        risk = get_risk(event)
        if risk:
            deny(risk)
        else:
            print("{}")
    except Exception:
        deny("The tool request could not be verified; the operation is blocked.")


if __name__ == "__main__":
    main()