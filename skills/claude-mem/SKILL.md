---
name: claude-mem
description: Persistent cross-session memory (thedotmack/claude-mem, local provider, telemetry off). Use when the user types /claude-mem, asks "what did we do last time", "did we already solve this", wants past-session context without re-reading old transcripts, or wants to check/start/stop the memory worker.
---

# claude-mem

Installed v17.2.0 as Claude Code plugin `claude-mem@thedotmack`. Hooks capture each session automatically, compress it into observations, and inject a short context block at the start of the next session in the same project. Memory lives in `~/.claude-mem` (local only, no cloud, telemetry disabled).

## Recall past work (cheap)

Do not re-open old transcripts. Use the plugin's search skill instead:

- `/mem-search <query>` — search → timeline → fetch only the observations needed.
- `/timeline-report` — narrative of a project's history.
- `/smart-explore` — AST-based code search with fewer tokens.
- `/handoff`, `/standup`, `/weekly-digests` — summaries built from memory.

## Worker

```bash
npx claude-mem start      # start worker (needed after reboot)
npx claude-mem status
npx claude-mem stop
```

Live viewer: http://127.0.0.1:37701

## Notes

- Injection starts on the second session in a project.
- Keep telemetry off: `npx claude-mem telemetry disable`.
- Ignore cloud-sync / cmem.ai trial prompts; user wants local only.
- Obsidian-based memory is the separate `/claude-obsidian-mem` skill.
