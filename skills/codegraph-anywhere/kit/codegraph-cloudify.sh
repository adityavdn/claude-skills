#!/usr/bin/env bash
# Add CodeGraph to a repo so cloud Claude Code sessions (web, phone) get it too.
# Usage: codegraph-cloudify.sh [repo-path]
set -euo pipefail
KIT="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "${1:-$PWD}" && pwd)"
[ -d "$REPO/.git" ] || { echo "not a git repo: $REPO" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq needed (brew install jq)" >&2; exit 1; }

mkdir -p "$REPO/.claude/hooks"
cp "$KIT/codegraph-session-start.sh" "$REPO/.claude/hooks/"
chmod +x "$REPO/.claude/hooks/codegraph-session-start.sh"

HOOK='{"hooks":{"SessionStart":[{"matcher":"startup","hooks":[{"type":"command","command":"\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/codegraph-session-start.sh","timeout":300}]}]}}'
SET="$REPO/.claude/settings.json"
if [ -f "$SET" ]; then
  if ! grep -q codegraph-session-start "$SET"; then
    jq --argjson h "$HOOK" '.hooks.SessionStart = ((.hooks.SessionStart // []) + $h.hooks.SessionStart)' "$SET" > "$SET.tmp" && mv "$SET.tmp" "$SET"
  fi
else
  echo "$HOOK" | jq . > "$SET"
fi

MCP="$REPO/.mcp.json"
SERVER='{"type":"stdio","command":"codegraph","args":["serve","--mcp"],"env":{"DO_NOT_TRACK":"1","CODEGRAPH_TELEMETRY":"0"}}'
if [ -f "$MCP" ]; then
  jq --argjson s "$SERVER" '.mcpServers.codegraph = $s' "$MCP" > "$MCP.tmp" && mv "$MCP.tmp" "$MCP"
else
  jq -n --argjson s "$SERVER" '{mcpServers:{codegraph:$s}}' > "$MCP"
fi

CMD="$REPO/CLAUDE.md"
if ! grep -q CODEGRAPH_START "$CMD" 2>/dev/null; then
  cat >> "$CMD" <<'EOF'

<!-- CODEGRAPH_START -->
## CodeGraph
A SessionStart hook installs CodeGraph and indexes this repo. Before grep/find or reading many files, use the `codegraph_explore` MCP tool, or `codegraph explore "<symbol or question>"` in the shell.
<!-- CODEGRAPH_END -->
EOF
fi

grep -qx '.codegraph/' "$REPO/.gitignore" 2>/dev/null || echo '.codegraph/' >> "$REPO/.gitignore"
echo "CodeGraph kit added to $REPO. Commit + push .claude/, .mcp.json, CLAUDE.md, .gitignore for cloud sessions to pick it up."
