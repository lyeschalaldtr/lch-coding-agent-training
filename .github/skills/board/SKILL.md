---
name: board
description: Read, pick, update, and close work items in the GitHub Project for this dbt lab.
---

# GitHub Project workflow

Use the GitHub MCP tools for board operations; never modify the board through a hand-made API call. The `project-management.instructions.md` file defines the local lifecycle rules.

Exception under Claude Code: use the GitHub CLI `gh` instead of the MCP tools (`gh issue`, `gh pr`, `gh project item-add`/`item-edit`, and `gh api` for sub-issues and read-back). The rest of this procedure applies unchanged.

## Pick a task

1. Read the issue and its parent. Check its acceptance criteria, comments, and current project status.
2. Confirm it belongs to the `de-lab` project (#12) and that the issue authorizes the files to be changed.
3. Set its project status to `In Progress`, then read the item back to verify the update.
4. Inspect the nearest implementation and tests. Keep the work limited to this issue.

## Update and deliver

- If a failed check changes the understanding of the task, add a factual progress comment to the issue.
- Before delivery, verify the focused checks, commit with a Conventional Commit message containing `Closes #<number>`, push the task branch, and open a pull request with the same closing reference.
- Read back every issue or project item after a board update. If a board write fails or is interrupted, read its current state before retrying.
- Leave the issue `In Progress` while its pull request is unmerged. Do not mark the issue or its parent `Done` just because a pull request exists.

## Close

After merge, add a short issue comment naming the files changed and the checks run, then set the issue to `Done` and read it back. Close a parent only after all of its children are complete.