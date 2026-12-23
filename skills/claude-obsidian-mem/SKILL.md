---
name: claude-obsidian-mem
description: Obsidian-vault session memory (lucasrosati/claude-code-memory-setup). Use when the user types /claude-obsidian-mem, wants to save or resume a session into Obsidian, pin a decision to memory, import Claude chats into the vault, or load past-session context cheaply from vault logs instead of old transcripts.
---

# claude-obsidian-mem

Vault: `$VAULT_DIR` = `~/Documents/Obsidian Vault` (set in `~/.claude/settings.json` env).
Project = basename of git top-level (or cwd). Logs go to `<vault>/<project>/logs/` if that folder exists, else `<vault>/logs/`.

## Commands (in `~/.claude/commands/`)

| Command | Does |
|---|---|
| `/resume [N] [topic]` | Load last N (default 3) session logs + recent decisions. Cheapest way to restore context |
| `/save` | Rich session log + consolidate durable memory (decisions, insights, facts) |
| `/memorize [item]` | Pin one item (or the whole session so far) to memory mid-session |
| `/commit` | Commit + push, then `/save` (no Claude co-author line) |

## Automatic

- `SessionEnd` hook runs `~/scripts/session_autosave.py`: zero LLM calls, parses the transcript, writes a minimal `*-auto-session.md` log. Skips sessions with < 2 user messages. Log: `~/scripts/autosave.log`.

## Import old chats into the vault

```bash
bash ~/scripts/sync_claude_obsidian.sh
```

Uses `claude-extract` (claude-conversation-extractor) → `~/claude-exports` → `claude_to_obsidian.py` adds frontmatter, auto-tags and wikilinks.

## Per-project folder

To route a repo's logs into its own vault folder: `mkdir -p "$VAULT_DIR/<repo-name>/logs"`.

## Notes

- SEM-2 study vault (`~/Desktop/SEM-2`) is separate; do not write logs there unless asked.
- For automatic semantic memory without the vault, see `/claude-mem`.
