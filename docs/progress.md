# Progress

Last updated: 2026-09-03

## Current State

The repository is being organized as a shared workspace for coding agents and reusable AI-development skills.

### Completed

- Added root-level `AGENTS.md` for Codex / OpenCode / other coding agents.
- Added `docs/context.md` for long-lived engineering context.
- Kept the existing `skills/` directory as the canonical location for reusable skills.
- Documented conventions for MCP/tool calling, tokenizer transformations, proxy debugging, testing, and secret handling.

## Existing Repository Items

- `skills/` — reusable skills.
- `a2a_mcp.zip` — existing A2A/MCP experiment artifact.
- `.gitkeep` — repository placeholder file.

## Recommended Next Improvements

- Add a root `README.md` explaining how to use this repository from Codex, ChatGPT, and OpenCode.
- Add `.gitignore` for `.env`, Python caches, notebook checkpoints, IDE files, and generated artifacts.
- Gradually move useful code out of archive files such as `a2a_mcp.zip` into normal version-controlled directories when the experiment becomes active again.
- For each active technical project, create a dedicated directory with its own local `README.md` and, when necessary, a more specific nested `AGENTS.md`.

## Active Notes

When continuing a task, add only information another agent would actually need to resume the work. Avoid turning this file into a full diary.

Suggested format:

```markdown
## YYYY-MM-DD — Short task name

### Goal
...

### Findings
...

### Decisions
...

### Next
- [ ] ...
```

## Session Continuity Rule

If an important conclusion currently exists only in ChatGPT/Codex conversation history, write the durable part into `docs/context.md` or the relevant project documentation before relying on it in future sessions.