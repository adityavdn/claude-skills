---
name: freellmapi
description: Run FreeLLMAPI, a local OpenAI-compatible /v1 gateway that routes over ~87 free LLM providers (Groq, Gemini, OpenRouter, Cerebras, etc.) with fallback chains. Use when the user wants a free LLM endpoint for a script, app, notebook or coding agent, wants to start/stop the gateway, add provider keys, or point an OpenAI SDK at free models.
---

# FreeLLMAPI

Source clone: `~/.claude/skill-src/freellmapi` (deps installed, `.env` with ENCRYPTION_KEY + PORT=3001 already made, chmod 600). Docker is NOT installed on this Mac, so run it with Node.

## Start / stop

```bash
cd ~/.claude/skill-src/freellmapi && npm run dev     # run in background; UI + API on http://localhost:3001
```

Stop: kill the background task. Update: `git -C ~/.claude/skill-src/freellmapi pull && npm install`.

## First run (user does this, not Claude)

1. Open http://localhost:3001 and create the admin login.
2. **Keys** page: the user pastes their own free provider keys. Never type keys for them.
3. Copy the unified `freellmapi-…` key from the Keys page header.

## Use it

OpenAI-compatible: base URL `http://localhost:3001/v1`, bearer = unified key, model `auto` (router picks) or a listed model id.

```python
from openai import OpenAI
c = OpenAI(base_url="http://localhost:3001/v1", api_key=os.environ["FREELLMAPI_KEY"])
c.chat.completions.create(model="auto", messages=[{"role":"user","content":"hi"}])
```

Docs: `docs/en/api/01-rest-api.md`, agent recipes `docs/en/clients/01-agent-clients.md`.

## Do not

- Do not run `npx freellmapi setup-claude` unless the user asks: it reroutes Claude Code itself to free models.
- Do not commit `.env` or put the unified key in code; read it from an env var.
- Free tiers have quotas; say so when a request fails with 429.
