# AGENTS.md

## Purpose

This repository is a shared workspace for reusable AI-agent skills, experiments, utilities, and project context.

The goal is to make the repository understandable and usable across different coding agents and interfaces, including Codex, ChatGPT, OpenCode, and other agentic development tools.

Before making non-trivial changes, read this file and the relevant files under `docs/`.

## Repository Structure

```text
gpt_test1/
├── AGENTS.md              # Shared instructions for coding agents
├── docs/
│   ├── context.md         # Long-lived project/workspace context
│   └── progress.md        # Current work, decisions, and next steps
├── skills/                # Reusable agent skills
├── a2a_mcp.zip            # Existing A2A/MCP experiment artifact
└── .gitkeep
```

## Working Principles

1. Prefer small, reviewable changes over large rewrites.
2. Preserve existing behavior unless the task explicitly asks for a breaking change.
3. Read existing implementation before proposing a replacement.
4. Do not silently change public interfaces, file formats, prompts, tool schemas, or protocol behavior.
5. When assumptions are necessary, record important ones in `docs/progress.md`.
6. For experiments, separate exploratory code from reusable production code.
7. Never commit secrets, tokens, API keys, passwords, private certificates, or `.env` contents.
8. Prefer configuration through environment variables or config files with safe examples.

## Skills Convention

All reusable skills belong under `skills/`.

Recommended layout:

```text
skills/<skill-name>/
├── SKILL.md
├── README.md              # optional
├── scripts/               # optional
├── references/            # optional
└── assets/                # optional
```

Each `SKILL.md` should clearly describe:

- purpose and trigger conditions;
- expected inputs;
- step-by-step workflow;
- expected outputs;
- constraints and failure modes;
- tool or environment requirements;
- examples when they materially improve clarity.

Keep skills focused. If a skill becomes responsible for several unrelated workflows, split it.

## Coding Guidelines

### Python

- Prefer readable, typed Python for reusable code.
- Keep functions focused and avoid unnecessary abstractions.
- Use explicit error handling around network, filesystem, model, and tool boundaries.
- Add comments for non-obvious protocol or tokenizer behavior, not for trivial syntax.
- Do not hide important constants inside implementation code when they should be configuration.

### Tests

For behavior-changing code:

- add or update the smallest useful test;
- test boundary conditions and failure cases when practical;
- avoid tests that only duplicate implementation details;
- report what was tested and what was not tested.

## AI / LLM Engineering Guidelines

This workspace may contain model serving, tokenizer, MCP, function-calling, agent, and obfuscation experiments.

When working in those areas:

1. Distinguish transport encoding, tokenizer behavior, model token IDs, and application-level text. Do not treat them as interchangeable.
2. Preserve exact tool/function names and structured schemas unless a task explicitly requires changing them.
3. For tokenizer or vocabulary transformations, verify mappings in both directions with deterministic tests.
4. For proxy layers, record the request/response boundary and which layer owns serialization/deserialization.
5. For MCP or tool calling, preserve protocol-compliant JSON and avoid transformations that can corrupt function names or arguments.
6. When debugging model-serving issues, compare the smallest reproducible request across the direct backend and proxy path.
7. Prefer evidence from logs, token IDs, assertions, and minimal reproductions over speculative fixes.

## Documentation Rules

Use `docs/context.md` for information that should remain useful for weeks or months, such as architecture, conventions, constraints, and recurring workflows.

Use `docs/progress.md` for short-lived state, including:

- what is currently being worked on;
- recent decisions;
- unresolved problems;
- next actions;
- commands or observations that are useful for continuing the task.

When a temporary decision becomes stable, move the durable part into `docs/context.md`.

## Agent Workflow

For a non-trivial task:

1. Read `AGENTS.md`.
2. Read `docs/context.md`.
3. Read the relevant source/skill files.
4. Check `docs/progress.md` when continuing previous work.
5. Identify the smallest safe change.
6. Implement the change.
7. Run relevant checks/tests when available.
8. Summarize changed files, behavior, verification, and remaining risks.
9. Update `docs/progress.md` if the work introduces an important decision or unfinished follow-up.

## Git Practices

- Keep commits focused on one logical change.
- Use descriptive commit messages.
- Do not commit generated caches, credentials, large temporary outputs, or local environment files.
- Do not rewrite unrelated files just for formatting.
- Before deleting or substantially replacing existing work, understand why it exists.

## Communication Style for Agents

When reporting work:

- lead with the result;
- name the files changed;
- explain important technical decisions;
- report tests/checks actually performed;
- clearly separate confirmed facts from assumptions;
- surface blockers rather than masking them with speculative workarounds.

## Source of Truth

For repository-specific behavior, the source code and committed documentation in this repository are the source of truth.

Chat history can provide useful context, but important decisions that future agents need should be written into the repository so they do not depend on one ChatGPT or Codex conversation.