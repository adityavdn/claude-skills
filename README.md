# Claude Code skills I use

A catalog of my skills, for anyone to browse.

- `skills/` holds the files of skills whose licence allows re-sharing, plus my own small wrappers. Copy a folder into `~/.claude/skills/` to use it.
- Third-party skills keep their authors' licences (see `LICENSES/`). Credit goes to them; get updates from their repos.
- Everything else, including Anthropic's built-in skills (Part B), is listed but not copied.
- Offensive security skills (`red`) are for authorised testing only.

## Sources of the copied skills
| Upstream | Folders here |
|---|---|
| `Jakeschincariol/linkedin-agent-skill` | `li-audit`, `li-carousel`, `li-comment`, `li-dm`, `li-human`, `li-inbox`, `li-plan`, `li-post`, `li-profile`, `li-reply`, `li-repurpose`, `li-templates` |
| `Jakeschincariol/replica-skill` | `replica-architect`, `replica-backend`, `replica-brand`, `replica-build`, `replica-deploy`, `replica-design`, `replica-diff`, `replica-entrepreneur`, `replica-launch`, `replica-recon`, `replica-test` |
| `Nutlope/hallmark` | `hallmark` |
| `Panniantong/Agent-Reach` | `agent-reach` |
| `SnailSploit/claude-red` | `red` |
| `blader/humanizer` | `humanizer` |
| `cathrynlavery/diagram-design` | `diagram-design` |
| `elayadesign/ai-design-skills` | `ai-design` |
| `headroomlabs-ai/headroom` | `headroom` |
| `lewislulu/html-ppt-skill` | `ppt-styles` |
| `mattpocock/skills` | `mattpocock` |
| `morluto/rea` | `rea` |
| `obra/superpowers` | `brainstorming`, `diagnosing-superpowers`, `dispatching-parallel-agents`, `executing-plans`, `finishing-a-development-branch`, `receiving-code-review`, `requesting-code-review`, `subagent-driven-development`, `superpowers`, `systematic-debugging`, `test-driven-development`, `using-git-worktrees`, `verification-before-completion`, `writing-plans`, `writing-skills` |
| `open-gsd/gsd-core` | `gsd`, `gsd-discuss-phase`, `gsd-execute-phase`, `gsd-help`, `gsd-new-project`, `gsd-phase`, `gsd-plan-phase`, `gsd-surface`, `gsd-update` |
| `pbakaus/impeccable` | `impeccable` |
| `ruvnet/RuView` | `ruview-advanced-sensing`, `ruview-applications`, `ruview-cli-api`, `ruview-configure`, `ruview-hardware-setup`, `ruview-mmwave`, `ruview-model-training`, `ruview-quickstart`, `ruview-rvagent`, `ruview-verify` |
| `safishamsi/graphify` | `graphify` |
| `tt-a1i/archify` | `live-diagram` |
| `whaleyxbt/claude-motion` | `machinebuild` |
| `wheresryan22/anatomy` | `anatomy` |
| `zarazhangrui/frontend-slides` | `frontend-slides` |

## Other sources
| Skill | Source |
|---|---|
| `n8n` | https://github.com/n8n-io/n8n |
| `caveman, cavecrew, ultracave, megacave` | https://github.com/JuliusBrussee/caveman |
| `ponytail` | https://github.com/DietrichGebert/ponytail |
| `rtk` | https://github.com/rtk-ai/rtk |
| `codegraph` | https://github.com/colbymchenry/codegraph |
| `lemo-opuscar` | https://github.com/lemomo-ai/lemo-opuscar |
| `claude-mem` | https://github.com/thedotmack/claude-mem |
| `claude-obsidian-mem` | https://github.com/lucasrosati/claude-code-memory-setup |
| `react-components` | https://github.com/DavidHDev/react-bits |
| `gsap` | https://github.com/greensock/GSAP |
| `smoothscroll` | https://github.com/darkroomengineering/lenis |
| `shadergradient` | https://github.com/ruucm/shadergradient |
| `3d-animation-for-website` | https://github.com/tengbao/vanta |
| `firecrawl` | https://github.com/firecrawl/firecrawl |
| `Anthropic skills (Part B documents, design)` | https://github.com/anthropics/skills |

---

# PART A — Skills I installed or made

## A1. Web design
| Skill | Use it for |
|---|---|
| `/hallmark` | Build a new page/site from 50 themes, linted against AI-looking tells. `redesign`, `audit` |
| `/impeccable` | Improve existing UI: `critique`, `audit`, `polish`, `bolder`, `quieter`, `layout`, `typeset`, `animate`, `harden` |
| `/ai-design` | House rules: landing-page strategy + copy, Tailwind tokens, Figma (bundles landing-page-design + figma-designer) |

## A2. Web motion & effects
| Skill | Use it for |
|---|---|
| `/gsap` | GSAP animation: tweens/timelines, ScrollTrigger, Flip, SplitText, motion paths, React useGSAP |
| `/smoothscroll` | Smooth/inertia scrolling with Lenis; GSAP ScrollTrigger sync |
| `/shadergradient` | Animated 3D gradient hero/background (React, Next, Vue, Nuxt) |
| `/3d-animation-for-website` | Animated 3D WebGL background with Vanta.js (14 effects) |
| `/react-components` | 215+ ready-made animated React components/backgrounds (React Bits) |

## A3. Presentations
| Skill | Use it for |
|---|---|
| `/frontend-slides` | Build HTML slide decks from scratch or convert a PowerPoint; 34 templates, PDF export |
| `/ppt-styles` | HTML PPT Studio: 36 themes, 15 full-deck templates, 36 layouts, 27 CSS + 20 canvas animations, presenter mode with speaker script (S key), PNG export |

## A4. Diagrams
| Skill | Use it for |
|---|---|
| `/diagram-design` | 45 diagram types (architecture, flowchart, sequence, ER, Gantt, Sankey...) as static branded HTML/SVG |
| `/live-diagram` | Interactive, explorable diagrams (10 types) + one-page explainers, code-backed from a repo |
| `/anatomy` | Crafted interactive isometric SVG figures/explainers (Linear-style drawings), optional WebGL effects, A4 PDF export |

## A5. Machines & 3D objects
| Skill | Use it for |
|---|---|
| `/machinebuild` | Interactive 3D simulator of a real machine (engine, gearbox, pump) as one HTML page; optional 60fps video |

## A6. Humanizing & writing
| Skill | Use it for |
|---|---|
| `/humanizer` | Rewrite AI-sounding text so it reads like a person wrote it (meaning unchanged) |

## A7. Dev workflow — full flows
| Skill | Use it for |
|---|---|
| `/superpowers` | End-to-end feature work: brainstorm → plan → test-first build → review → verify → finish branch |
| `/mattpocock` | Matt Pocock's flow: `grill-me`, `to-spec`, `to-tickets`, `implement`, `tdd`, `diagnosing-bugs`, `pr`, `retro`... (30 sub-skills) |
| `/gsd` | GSD spec-driven phase loop: `new-project`, `discuss-phase`, `plan-phase`, `execute-phase`, `phase`, `help` |

## A8. Dev workflow — single steps (Superpowers)
| Skill | Use it for |
|---|---|
| `/brainstorming` `/writing-plans` `/executing-plans` | Shape an idea, write a plan, execute it |
| `/test-driven-development` `/systematic-debugging` | Build test-first, debug a hard bug |
| `/requesting-code-review` `/receiving-code-review` `/verification-before-completion` | Review and verify work |
| `/using-git-worktrees` `/finishing-a-development-branch` | Isolate work, wrap up a branch |
| `/subagent-driven-development` `/dispatching-parallel-agents` | Run tasks across subagents |
| `/writing-skills` `/diagnosing-superpowers` | Author skills; debug a superpowers session |

## A9. Codebase & context
| Skill | Use it for |
|---|---|
| `/graphify` | Map a folder or repo into a knowledge graph (graph.html, GRAPH_REPORT.md, graph.json); then query/path/explain |
| `/headroom` | Compress big JSON/tool output before reading it; savings stats; ast-grep/difftastic/scc tools |
| `/codegraph-anywhere` | CodeGraph code-graph MCP everywhere: local is global already; `kit/codegraph-cloudify.sh <repo>` adds it for cloud/phone sessions. Agent: `codegraph` |
| `rtk` | Token-saving CLI proxy (Homebrew, v1.4.0): hook rewrites `git status` etc. to `rtk git status`, 60-90% less command output. `rtk gain` shows savings, `rtk discover` finds misses. Global hook, no slash command |

## A10. Reverse engineering
| Skill | Use it for |
|---|---|
| `/rea` | How a shipped app, binary, package or site works, with evidence. Only on software you own or are authorised to analyse |

## A11. Offensive security / hacking (authorized only)
| Skill | Use it for |
|---|---|
| `/red` | claude-red: 76 pentest/CTF/research methodology skills (web, API, AD, cloud, wireless, exploit-dev, fuzzing, recon, privesc...). Invoke-only; confirms target + authorization first |

## A12. Mac automation
| Skill | Use it for |
|---|---|
| `/mac-browser` | Drive your real Safari or Chrome via osascript: tabs, open, read text, find refs, click, type, JS, keys, screenshots |

## A13. LinkedIn
| Skill | Use it for |
|---|---|
| `/li-post` | Write a LinkedIn post from 21 hook formulas in your voice, humanized |
| `/li-comment` | Write comments on others' posts that read human, not bot |
| `/li-reply` | Draft replies to comments under your own posts, sorted by value |
| `/li-profile` | Score a profile out of 100 (12-part rubric), rewrite weak sections |
| `/li-plan` | Plan the week: what to post, when, who to engage with |
| `/li-carousel` | Build a document/carousel post: slide copy, cover, PDF |
| `/li-dm` | Connection notes + DM follow-ups (invite, first msg, 2 follow-ups) |
| `/li-inbox` | Triage inbox: sort DMs into leads/recruiters/peers/spam, draft replies |
| `/li-audit` | Post-mortem: which posts worked, why, what to stop |
| `/li-repurpose` | Turn long content (video, podcast, blog) into a week of LinkedIn posts |
| `/li-human` | Strip AI fingerprint (em dashes, slop words, watermarks), score against 5-check panel |

## A14. App cloning (Replica)
| Skill | Use it for |
|---|---|
| `/replica-recon` | Reverse-engineer an app: screens, components, data model, feature matrix from public sources |
| `/replica-architect` | Plan stack, DB schema, API routes from recon map |
| `/replica-design` | Rebuild design system: tokens, components, contrast checker |
| `/replica-build` | Rebuild app screen by screen, fresh code, tick off feature matrix |
| `/replica-backend` | Auth, DB migrations, Stripe payments, email, background jobs |
| `/replica-brand` | Name, rebrand, palette, logo brief, sweep for leftovers |
| `/replica-entrepreneur` | Read real user reviews, find gaps, build fix plan + positioning |
| `/replica-diff` | Parity score vs original: feature matrix + screenshot layout diff |
| `/replica-test` | Generated tests from recon flows: happy paths + edge cases, Playwright |
| `/replica-deploy` | Ship live: preflight gate, prod DB, DNS, Stripe live, monitoring |
| `/replica-launch` | Landing page, pricing, store listing, go-to-market |

## A15. Workflow automation (n8n)
| Skill | Use it for |
|---|---|
| `/n8n` | n8n development plugin: `n8n:plan` (Linear issue planning), `n8n:triage` (issue triage), `n8n:setup-mcps` (MCP server setup), `n8n:developer` agent |

## A16. Web & social reading
| Skill | Use it for |
|---|---|
| `/agent-reach` | Read Twitter/X, Reddit, YouTube, GitHub, Bilibili, V2EX, any web page from the CLI (`agent-reach`, uv tool). Read-only |

## A17. Free LLM gateway
| Skill | Use it for |
|---|---|
| `/freellmapi` | Local OpenAI-compatible `/v1` over ~87 free LLM providers with fallback (Node, port 3001; add your own keys) |

## A18. Film & video styles
| Skill | Use it for |
|---|---|
| `/lemo-opuscar` | 99 film/cinema looks as code: grade, framing, motion presets for video, image prompts, web visuals |

## A19. WiFi sensing (RuView)
| Skill | Use it for |
|---|---|
| `/ruview-quickstart` `/ruview-configure` `/ruview-hardware-setup` | Get RuView running, set it up, wire ESP32/router hardware |
| `/ruview-advanced-sensing` `/ruview-mmwave` `/ruview-applications` | Presence, pose, breathing/heart sensing; mmWave; use-case recipes |
| `/ruview-cli-api` `/ruview-rvagent` `/ruview-model-training` `/ruview-verify` | CLI/API, agent, train models, verify output |

## A20. Session memory (save tokens on history)
| Skill | Use it for |
|---|---|
| `/claude-mem` | Auto cross-session memory (local, telemetry off): `/mem-search`, `/timeline-report`, `/smart-explore`; worker `npx claude-mem start` |
| `/claude-obsidian-mem` | Obsidian-vault memory: `/resume`, `/save`, `/memorize`, `/commit`; SessionEnd auto-log; chat import to vault |

---

# PART B — Anthropic & built-in skills (not added by me)

Reference only. Offer these when Part A has nothing fitting, or the user asks.

## B1. Documents & office files
| Skill | Use it for |
|---|---|
| `docs` | Editable, shareable docs (reports, proposals, letters) |
| `docx` | Microsoft Word files (.docx/.dotx) |
| `pptx` | PowerPoint decks (.pptx) |
| `xlsx` | Excel spreadsheets (.xlsx) |
| `pdf` | Read/fill/build PDFs |
| `doc-coauthoring` | Structured co-writing of docs/specs/proposals |
| `internal-comms` | Internal announcements and updates |
| `resume-tailoring`, `tailored-resume-generator` | Tailor/generate a resume |
| `google-workspace` | Google Docs/Sheets/Drive tasks |

## B2. Design, artifacts & visuals
| Skill | Use it for |
|---|---|
| `artifact-design`, `artifact-diagramming`, `artifact-capabilities` | Build/diagram/empower interactive Artifact pages |
| `web-artifacts-builder` | Build web-app artifacts |
| `canvas-design` | Poster/art/static design as PNG/PDF |
| `algorithmic-art` | Generative art with p5.js |
| `brand-guidelines` | Apply Anthropic brand look |
| `theme-factory` | Make visual themes |
| `apple-design` | Apple-style UI/motion |
| `ui-ux-pro-max` | Deep UI/UX design guidance |
| `slack-gif-creator` | Animated GIFs for Slack |
| `dataviz` | Chart/graph/dashboard design method |

## B3. Data & analytics
| Skill | Use it for |
|---|---|
| `data:analyze` | Answer data questions, from lookups to full analyses |
| `data:build-dashboard` | Interactive HTML dashboard |
| `data:create-viz`, `data:data-visualization` | Publication-quality charts |
| `data:explore-data` | Profile/QA a dataset |
| `data:sql-queries`, `data:write-query` | Write/optimize SQL (any dialect) |
| `data:statistical-analysis` | Stats, trends, outliers, significance |
| `data:validate-data` | QA an analysis before sharing |
| `data:data-context-extractor` | Build a company-specific data skill |

## B4. Research & web
| Skill | Use it for |
|---|---|
| `deep-research` | Multi-source research synthesized into a report |
| `firecrawl:firecrawl` + `scrape`/`search`/`crawl`/`map`/`agent`/`download`/`interact`/`monitor`/`parse` | Live-web scraping, search, crawl, extract, monitor, file parse |
| `firecrawl:firecrawl-developer-index`, `firecrawl-research-index` | Search dev docs / research papers |
| `firecrawl:skill-gen` | Generate a skill from a docs URL |
| `video-analysis` | Analyze a video's content |
| `see` | Look at images/screenshots |

## B5. Engineering workflow
| Skill | Use it for |
|---|---|
| `engineering:architecture`, `system-design` | ADRs, system/API design |
| `engineering:code-review`, `/code-review` | Review a diff/PR for bugs, security, perf |
| `engineering:debug`, `security-review` | Structured debugging / security review |
| `engineering:testing-strategy`, `tech-debt`, `deploy-checklist` | Test plans, debt audit, pre-deploy checks |
| `engineering:documentation`, `incident-response`, `standup` | Docs, incidents, standup updates |
| `simplify` | Clean up changed code (quality only) |
| `init` | Create a CLAUDE.md for a repo |
| `run` | Launch/screenshot this project's app |

## B6. Design & UX process
| Skill | Use it for |
|---|---|
| `design:design-critique` | Structured design feedback |
| `design:accessibility-review` | WCAG audit |
| `design:design-handoff`, `design-system` | Dev handoff specs, design-system work |
| `design:user-research`, `research-synthesis` | Plan research, synthesize findings |
| `design:ux-copy` | Microcopy, errors, empty states, CTAs |

## B7. Productivity & memory
| Skill | Use it for |
|---|---|
| `productivity:task-management`, `start`, `update` | Track tasks, bootstrap, sync |
| `productivity:memory-management` | Two-tier working memory / knowledge base |
| `import-memory` | Import existing memory |
| `morning` | Morning briefing routine |
| `omniroute` | Route a request to the right tool |

## B8. Computer & browser control
| Skill | Use it for |
|---|---|
| `computer-use` | Control the user's desktop apps |
| `built-in-browser` | The in-app browser pane |
| `chrome-browser` | Claude in Chrome (real browser) |

## B9. Claude Code config, skills & plugins (meta)
| Skill | Use it for |
|---|---|
| `update-config` | Edit settings.json: hooks, permissions, env |
| `keybindings-help` | Customize keyboard shortcuts |
| `fewer-permission-prompts` | Allowlist common tool calls |
| `loop` | Run a prompt/command on a recurring interval |
| `plugin-authoring` | Build a Claude Code mod/plugin |
| `skill-creator`, `skill-share` | Create / share a skill |
| `mcp-builder` | Build an MCP server |
| `claude-api` | Claude API / SDK reference |
| `cowork-plugin-management:*` | Create/customize a Cowork plugin |
| `session-start-hook` | Author a SessionStart hook for a repo |
| `artifact-emulator` | Preview an artifact you built |

## B10. Style & token-saving
| Skill | Use it for |
|---|---|
| `caveman` | Ultra-compressed "caveman" replies to save tokens |
| `ultracave` | Grammar-stripped maximum compression mode |
| `megacave` | Classical Chinese (文言文) compression |
| `cavecrew` | Compressed subagents: investigator, builder, reviewer |
| `caveman-compress` | Compress large memory/context files |
| `caveman-commit` | Terse git commits in caveman style |
| `caveman-review` | Compressed code review |
| `caveman-explore` | Compressed codebase exploration |
| `caveman-discover` | Discover patterns/architecture compressed |
| `caveman-learn` | Compressed learning from code |
| `caveman-manage` | Compressed project management |
| `caveman-optimize` | Compressed performance optimization |
| `caveman-stats` | Token usage stats |
| `caveman-setup` | Configure caveman modes |
| `caveman-help` | Caveman skill reference |
| `caveman-evidence-review` | Evidence-backed compressed review |
| `investigate-first` | Read before you write, compressed |
| `lean-build` | Minimal implementation, compressed |
| `safe-refactor` | Compressed safe refactoring |
| `surgical-patch` | 1-2 file surgical edit, compressed |
| `verify-and-stop` | Verify then stop, compressed |
| `migration` | Compressed migration workflow |
| `ponytail` | Keep code to the smallest version that works |

<!-- CODEGRAPH_START -->
