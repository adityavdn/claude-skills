---
name: headroom
description: "Headroom token compression (headroomlabs-ai/headroom): shrink large tool outputs, JSON, logs and files before reading them, check token savings, use its bundled ast-grep/difftastic/scc tools, and set up `headroom wrap claude` or the proxy on the user's own machine. Use when the user types /headroom or asks to cut token usage with Headroom."
disable-model-invocation: true
---

# Headroom

Headroom compresses what an agent reads (tool output, JSON, logs, files) before it reaches the model, keeping the anomalies and dropping repetition. CLI `headroom` 0.42.0 is installed with the `code` extra (no PyTorch/ML extras).

## Always

- Prefix every `headroom` command and Headroom Python run with `HEADROOM_TELEMETRY=off`. Its upload beacon is on by default and posts usage data to `headroom-beacon.headroom-beacon.workers.dev`.
- Never run `headroom wrap`, `headroom deploy`, `headroom init`, `headroom install` or `headroom learn` in this session without the user asking for that exact command. They reroute model traffic, register MCP servers, add hooks or edit CLAUDE.md files.
- Compression is lossy on purpose. When an answer depends on an exact value, re-read the original for that value.

## Pick the job

| User wants | Do |
|---|---|
| Read a big JSON / API dump / log without spending the tokens | `HEADROOM_TELEMETRY=off /root/.local/share/uv/tools/headroom-ai/bin/python -I <skill-dir>/scripts/compress_file.py <file> "<question>"` then work from its stdout. Best on JSON arrays of similar records: it rewrites them as a compact table (`[500]{id:int,...}` then one CSV-style row each), tested 67 to 76% saved with the single error row kept. Plain repetitive text logs may come back uncompressed (0%): then use `grep`/`tail` instead. Content labelled as a file read is left alone by design, which is why the script labels it as a query result. |
| Structural code search or rewrite | `headroom sg` (ast-grep) |
| A diff that ignores formatting noise | `headroom diff a b` (difftastic) |
| Size and shape of a repo | `headroom loc <path>` (scc) |
| Savings so far | `headroom savings`, `headroom output-savings`, `headroom perf` |
| Compress everything automatically | Tell them to run this on their own machine, then restart: `headroom wrap claude` (undo: `headroom unwrap claude`), or `headroom proxy --port 8787`. It starts a local proxy and also installs the Serena MCP server unless they add `--code-memory none`. It cannot be applied to an already running cloud session. |
| Library use in their app | `from headroom import compress`; `result = compress(messages, model=...)`; send `result.messages`. |

Report the tokens before and after, and say what was dropped when it matters.
