import json
import re
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
MUTATING_TOOLS = {
    "apply_patch",
    "bash",
    "create",
    "edit",
    "insert",
    "multi_edit",
    "patch",
    "powershell",
    "replace",
    "str_replace",
    "write",
}
FILE_KEYS = {"file", "filename", "file_name", "filepath", "file_path", "path", "uri"}
PATCH_PATH = re.compile(r"(?im)^\s*\*{3}\s+(?:Add|Update|Delete) File:\s*(.+?)\s*$")


def emit_context(message):
    print(json.dumps({"additionalContext": message}))


def collect_path_values(value, paths):
    if isinstance(value, dict):
        for key, child in value.items():
            if key.lower() in FILE_KEYS and isinstance(child, str):
                paths.add(child)
            collect_path_values(child, paths)
    elif isinstance(value, list):
        for child in value:
            collect_path_values(child, paths)
    elif isinstance(value, str):
        for match in PATCH_PATH.findall(value):
            paths.add(match)
        if value.lstrip().startswith(("{", "[")):
            try:
                collect_path_values(json.loads(value), paths)
            except json.JSONDecodeError:
                pass


def changed_sql_paths():
    result = subprocess.run(
        ["git", "-c", "core.quotepath=false", "status", "--porcelain", "--untracked-files=all"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        return set()

    paths = set()
    for line in result.stdout.splitlines():
        path = line[3:].split(" -> ")[-1].strip()
        if path.lower().endswith(".sql"):
            paths.add(path)
    return paths


def resolve_sql_paths(raw_paths):
    resolved_paths = {}
    repository_root = ROOT.resolve()
    for raw_path in raw_paths:
        value = raw_path.strip().strip("\"'`")
        if not value.lower().endswith(".sql"):
            continue

        candidate = Path(value)
        if not candidate.is_absolute():
            candidate = repository_root / candidate
        resolved = candidate.resolve()
        try:
            relative = resolved.relative_to(repository_root)
        except ValueError:
            continue

        if any(part.lower() in {".git", ".venv", "target", "dbt_packages"} for part in relative.parts):
            continue
        resolved_paths[relative.as_posix()] = resolved
    return resolved_paths


def run_check(label, command):
    try:
        result = subprocess.run(
            command,
            cwd=ROOT,
            capture_output=True,
            text=True,
            timeout=90,
            check=False,
        )
    except (OSError, subprocess.TimeoutExpired) as error:
        return f"{label} could not complete: {error}"

    if result.returncode == 0:
        return None

    output = f"{result.stdout}\n{result.stderr}".strip()[-4000:]
    return f"{label} failed with exit code {result.returncode}:\n{output}"


def main():
    try:
        event = json.loads(sys.stdin.read() or "{}")
    except json.JSONDecodeError as error:
        emit_context(f"dbt checks were not run because the postToolUse payload was invalid: {error}")
        return

    if not isinstance(event, dict):
        print("{}")
        return

    tool_name = str(event.get("toolName", event.get("tool_name", ""))).rsplit(".", 1)[-1].lower()
    if tool_name not in MUTATING_TOOLS:
        print("{}")
        return

    tool_args = event.get("toolArgs", event.get("tool_input", {}))
    raw_paths = set()
    collect_path_values(tool_args, raw_paths)
    paths = resolve_sql_paths(raw_paths or changed_sql_paths())
    if not paths:
        print("{}")
        return

    failures = []
    existing_sql = [path for path, absolute in paths.items() if absolute.is_file()]
    if existing_sql:
        sqlfluff = ROOT / ".venv" / "Scripts" / "sqlfluff.exe"
        command = [str(sqlfluff), "lint", "--config", str(ROOT / ".sqlfluff"), *existing_sql]
        failure = run_check("SQLFluff lint", command)
        if failure:
            failures.append(failure)
    else:
        failures.append("SQLFluff lint was skipped because the changed SQL file was deleted.")

    dbt = ROOT / ".venv" / "Scripts" / "dbt.exe"
    failure = run_check("dbt parse", [str(dbt), "parse", "--project-dir", str(ROOT)])
    if failure:
        failures.append(failure)

    if failures:
        message = "SQL checks failed after a SQL edit. Do not report the change as validated; resolve these failures first.\n\n"
        emit_context(message + "\n\n".join(failures))
    else:
        print("{}")


if __name__ == "__main__":
    main()