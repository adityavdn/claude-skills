---
name: gsd
description: "Entry point for GSD Core (open-gsd/gsd-core), the spec-driven discuss, plan, execute, verify, ship phase loop run in fresh-context subagents. Use when the user types /gsd, optionally with a step such as /gsd new-project or /gsd plan-phase."
disable-model-invocation: true
---

# GSD

GSD Core v1.19.0 is installed globally with the `core` profile: skills `gsd-new-project`, `gsd-discuss-phase`, `gsd-plan-phase`, `gsd-execute-phase`, `gsd-phase`, `gsd-help`, `gsd-surface`, `gsd-update`; 20 `gsd-*` subagents in `~/.claude/agents/`; workflows in `~/.claude/gsd-core/`.

- `/gsd <step> [args]` → run the `gsd-<step>` skill with those args (for example `/gsd plan-phase 2` runs `gsd-plan-phase` with `2`).
- `/gsd` alone, or `/gsd help` → run `gsd-help`.
- `/gsd` with a situation and no step → pick the step: no `.planning/` yet means `gsd-new-project`; otherwise read `.planning/STATE.md` and pick the next step of discuss → plan → execute → verify → ship. Say which and why, then run it.
- A step not in the core profile (verify, ship, onboard, debug, quick...) → say it is not installed and that `/gsd surface` can enable more skills or a fuller profile.
