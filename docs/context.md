# Shared Workspace Context

## Overview

`gpt_test1` is a general-purpose workspace for reusable AI-agent skills, experiments, and supporting utilities.

It is intentionally not tied to a single model or one project. The repository should remain useful across ChatGPT, Codex, OpenCode, and similar coding-agent workflows.

## Primary Goals

- Keep reusable agent skills under version control.
- Store durable technical context in the repository instead of relying on chat history.
- Make it easy for a new coding agent to understand the workspace quickly.
- Support experiments involving LLM serving, agents, MCP/tool calling, tokenizers, and model-side utilities.
- Keep experimental artifacts separate from reusable components.

## Current Areas of Work

The workspace may contain work related to:

- reusable `SKILL.md`-based agent workflows;
- MCP and agent-to-agent experiments;
- model-serving proxies;
- tokenizer and vocabulary transformations;
- function/tool calling compatibility;
- OpenAI-compatible API adapters;
- Qwen-family and related model experiments;
- MindIE / Ascend-oriented model serving experiments;
- Python utilities for validation and debugging.

These are areas of work, not assumptions that every task belongs to all of them.

## Durable Engineering Context

### Tool / Function Calling

Function names, tool names, JSON argument structure, and schema semantics are protocol-level data.

Do not transform them as if they were ordinary natural-language text unless the protocol explicitly allows it.

When a proxy or tokenizer transformation is involved, validate tool calling separately from ordinary chat generation.

### Tokenizer / Vocabulary Work

When implementing token-ID transformations or vocabulary permutation:

- distinguish original token IDs from transformed/obfuscated token IDs;
- document the direction of every mapping;
- verify round-trip correctness;
- test special tokens separately;
- test chat-template output separately;
- test tool/function-call content separately;
- compare client-side tokenization against server-side tokenization with exact assertions where possible.

A transformation that works for normal text may still fail on protocol literals, special tokens, role markers, or function names.

### Proxy Boundaries

For model-serving proxies, document the full request path explicitly. A useful pattern is:

```text
client request
  -> request normalization
  -> chat template / tokenization
  -> transport transformation
  -> model server
  -> generated output
  -> inverse transformation
  -> protocol response
```

When debugging, identify exactly which layer first diverges from the direct-backend behavior.

### Minimal Reproductions

For difficult serving or tokenizer bugs, prefer a smallest reproducible case containing:

- one model;
- one tokenizer;
- one short prompt;
- one deterministic configuration where possible;
- printed token IDs or serialized payloads at each boundary;
- explicit assertions.

Only add MCP, tools, streaming, batching, or concurrency after the base path is verified.

## Repository Conventions

### `skills/`

Contains reusable agent skills.

A skill should be task-oriented and self-contained enough that another agent can understand when and how to use it.

### `docs/context.md`

Contains stable information that should survive across many coding sessions.

### `docs/progress.md`

Contains active state and continuation notes. It should stay concise enough that an agent can read it at the beginning of a session.

## Security and Privacy

Do not commit:

- API keys;
- GitHub tokens;
- cloud credentials;
- SSH private keys;
- internal passwords;
- `.env` files containing real secrets;
- proprietary model credentials or private certificates.

Safe examples should use placeholders such as:

```text
API_KEY=your_api_key_here
```

## Cross-Agent Usage

The intended workflow is:

```text
Git repository
   |
   +-- AGENTS.md          shared agent instructions
   +-- docs/context.md    durable context
   +-- docs/progress.md   current state
   +-- skills/            reusable workflows
   +-- source/artifacts   implementation
```

When moving between ChatGPT, Codex, OpenCode, or another coding agent, the repository should carry the important context forward.

Do not rely on a previous conversation being available to the next agent. If information matters for future implementation decisions, commit it here.