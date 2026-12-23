---
name: codegraph-anywhere
description: Make CodeGraph (code knowledge graph MCP) work in every Claude Code session - local desktop/CLI, cloud sessions on claude.ai/code, and sessions started from the phone. Use when the user wants codegraph in a repo, in the cloud, on mobile, "everywhere", or when a cloud session lacks the codegraph tools.
---

# CodeGraph anywhere

## Where it already works

- **Local (desktop app, CLI, VS Code) on this Mac:** global. `codegraph` npm package + `codegraph` MCP server in `~/.claude.json` + guidance block in `~/.claude/CLAUDE.md`. Index a repo once: `codegraph init --yes <repo>`.
- **Phone via Remote Control** into this Mac: same as local, nothing to add.

## Cloud sessions (claude.ai/code, phone-started cloud sessions)

These run in a fresh sandbox that only sees the repo, not `~/.claude`. Fix per repo:

```bash
bash ~/.claude/skills/codegraph-anywhere/kit/codegraph-cloudify.sh <repo-path>
```

It adds: `.claude/hooks/codegraph-session-start.sh` (installs codegraph, runs `init`/`sync`), a `SessionStart` hook in `.claude/settings.json`, a `codegraph` entry in `.mcp.json`, a short CLAUDE.md block, and `.codegraph/` in `.gitignore`. Telemetry off via `DO_NOT_TRACK=1`.

Then commit and push those files (ask the user first; follow their commit rules, no Claude co-author line). The cloud environment needs network access to npm.

## Using it

- MCP tool `codegraph_explore` first for "where/how/what calls" questions.
- Shell fallback: `codegraph explore "<question>"`, `codegraph node <symbol>`, `codegraph status`.
- No `.codegraph/` dir → run `codegraph init --yes .` (local) or skip.
- For deep code questions, delegate to the `codegraph` agent.
