# PROJECT KNOWLEDGE BASE

**Generated:** 2026-09-14
**Commit:** unavailable (`.git` has no repository metadata)
**Branch:** unavailable

## OVERVIEW

Configuration-and-automation workspace for discovering GitHub issue bounties and watching submitted PRs. The runtime is an external `open-bounty-radar` npm CLI, with optional TaskBounty MCP integration; this repository owns configuration, workflow, research, and setup glue rather than application source.

## STRUCTURE

```text
./
├── bounty-radar*.json       # scan/watch manifest and schemas
├── .github/workflows/       # scheduled scan and manual PR-watch workflow
├── research/                # research-backed bounty-hunting guidance
├── .openaxe/                # local agent skill/package support
├── setup-taskbounty-mcp.sh  # MCP setup helper
├── .mcp.json                # editor MCP server launch config
└── reports/                 # generated, gitignored scan/watch artifacts
```

There is no repository-owned `src/`, `lib/`, test, build, or deployment tree. Do not treat `node_modules/` or `reports/` as source: the former is installed dependency code and the latter is generated output.

## WHERE TO LOOK

| Task | Location | Notes |
|------|----------|-------|
| Change scan targets, filters, or notifications | `bounty-radar.config.json` | Retain the external `$schema`; token comes from `GITHUB_TOKEN`. |
| Change output routing or enable scan/watch | `bounty-radar.json` | Points the CLI at the separate scan and watch configs. |
| Track submitted PRs | `bounty-radar.watchlist.json` | Replace the example placeholder before running watch. |
| Change scheduled automation | `.github/workflows/bounty-scan.yml` | Weekday scan at 09:00 UTC; PR watch is manual-dispatch only. |
| Configure MCP integration | `.mcp.json`, `setup-taskbounty-mcp.sh` | These currently use different TaskBounty package names; inspect both before changing setup. |
| Read responsible contribution policy | `.openaxe/skills/bounty-hunter-responsible/SKILL.md` | Comment-first, reproduce, test, and human-review workflow. |
| Inspect generated results | `reports/` | Local/CI artifacts; ignored and not authoritative configuration. |

## CODE MAP

No first-party symbols or codegraph relationships are available. Runtime entry points are npm scripts in `package.json`:

| Entry point | Role |
|-------------|------|
| `npm run scan` | Run an explicit radar scan |
| `npm run watch` | Watch configured submitted PRs |
| `npm run radar` | Run the aggregate scan/watch manifest |
| `npm run validate` | Validate radar configuration without API work |
| `npm run doctor` | Diagnose environment/config/API state |
| `npm run mcp:taskbounty` | Launch the TaskBounty MCP server |

The external scan flow is: load manifest/config → query GitHub → enrich and rank candidates → write reports/state under `reports/`.

## CONVENTIONS

- Node.js `>=20`; npm `10.8.0`; package is ES modules (`"type": "module"`).
- Use `npm ci`; CI installs with `npm ci --ignore-scripts`.
- JSON uses two spaces and no trailing commas.
- Keep radar schema declarations and relative `./reports/...` paths intact.
- Runtime credentials are environment-based (`GITHUB_TOKEN`); never place tokens in JSON, scripts, or reports.
- Existing root scripts are the executable command contract. README quality gates (`typecheck`, `lint`, `format`, `test`, `build`) are not defined in this workspace.

## ANTI-PATTERNS (THIS PROJECT)

- Never auto-submit AI-generated PRs; human review is mandatory. Reconcile any setup/documentation wording that says agents submit PRs.
- Do not run scans or watch with the example watchlist entry still present.
- Do not assume generated reports reflect current configuration; they may be stale.
- Do not describe CI as fully pinned: most actions currently use mutable major tags.
- Do not treat `npm audit --audit-level=high || true` as a blocking security gate.
- Do not use the README’s unavailable quality-gate commands as validation evidence.

## COMMANDS

```bash
npm ci
npm run validate
npm run doctor
GITHUB_TOKEN=... npm run scan
npm run watch
npm run radar
```

`npm run clean` removes the generated `reports/` directory. `npm run dashboard` opens the local HTML report on systems with an `open` command.

## NOTES

- `npm run validate` is the reliable local config check; `npm run doctor` currently has a config-resolution issue reported by discovery.
- The workflow creates or updates a GitHub issue when `reports/action-plan.md` is non-empty; verify that the report contains candidates before relying on that signal.
- CI’s `force` dispatch input is declared but unused. The scan job has `issues: write` because it publishes daily reports.
