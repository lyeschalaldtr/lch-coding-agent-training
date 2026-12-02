@AGENTS.md

# Claude Code

This repository's harness is written for GitHub Copilot. Under Claude Code, work under that same harness; do not duplicate or change its rules here.

Before working on a board item, read:

- every file in `.github/instructions/`: apply each one to the files its `applyTo` pattern matches;
- the skills in `.github/skills/` that the task needs (`board`, `spec-to-tests`, `explore-source`, `adr`), and follow their procedure;
- `.github/pull_request_template.md` before opening a pull request.

Bridge to Claude Code:

- Hooks: `.claude/settings.json` runs the same `.github/hooks/*.py` scripts through `.claude/hooks/copilot_bridge.py`, which only translates their output. A hook denial is a stop: report it to the user and do not work around it.
- Reviewer: the `data-reviewer` subagent (`.claude/agents/data-reviewer.md`) follows `.github/agents/data-reviewer.agent.md`.
- Board and pull requests: use `gh`, not an MCP server (see the exception in the `board` skill).
