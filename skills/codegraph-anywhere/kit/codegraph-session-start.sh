#!/usr/bin/env bash
# SessionStart hook: make CodeGraph available in cloud / fresh sessions.
set -u
export DO_NOT_TRACK=1 CODEGRAPH_TELEMETRY=0
cd "${CLAUDE_PROJECT_DIR:-$PWD}" || exit 0

if ! command -v codegraph >/dev/null 2>&1; then
  npm install -g @colbymchenry/codegraph@latest >/dev/null 2>&1 \
    || { echo "codegraph: npm install failed, skipping" >&2; exit 0; }
fi

if [ -d .codegraph ]; then
  codegraph sync --quiet . >/dev/null 2>&1 || true
else
  codegraph init --yes --local-only . >/dev/null 2>&1 || true
fi

echo "CodeGraph ready: use the codegraph_explore MCP tool, or 'codegraph explore \"<question>\"' in the shell, before grep/find."
exit 0
