# Issue Bounty Hunter Workspace

A complete setup for discovering, tracking, and solving paid GitHub issues with automated workflows and AI assistance.

**Based on research of 17 primary sources (2024-2026) documenting real bounty hunter earnings, workflows, and pitfalls.**

---

## 🎯 Quick Start

```bash
# 1. Install dependencies
npm ci

# 2. Run manual scan (with your GitHub token)
GITHUB_TOKEN=ghp_xxxxxxxxxxxx npx open-bounty-radar radar

# 3. Open the interactive dashboard
open reports/bounty-report.html
```

## 📁 Project Structure

```
issue-bounty/
├── .github/
│   └── workflows/
│       └── bounty-scan.yml      # Automated daily bounty scanning
├── .openaxe/
│   └── skills/
│       └── bounty-hunter-responsible/  # Responsible hunting skill
├── research/
│   └── bounty-hunter-success-patterns.md  # 17-source research synthesis
├── bounty-radar.json            # Main radar config (scan + watch)
├── bounty-radar.config.json     # Scan configuration (repos + searches)
├── bounty-radar.watchlist.json  # PR watchlist for submitted PRs
├── setup-taskbounty-mcp.sh      # TaskBounty MCP server setup
├── .mcp.json                    # MCP server config for AI editors
├── package.json
├── .gitignore
└── reports/                     # Generated reports (gitignored)
    ├── bounty-report.html       # Interactive dashboard
    ├── dashboard.html           # Scan dashboard
    ├── action-plan.md           # Prioritized candidates
    ├── bounty-candidates.csv    # Export for analysis
    ├── pr-watch.html            # Submitted PR tracking
    └── radar-state.json         # State persistence
```

## ⚙️ Configuration

### GitHub Token
Required for API access. Set in environment or GitHub Actions:
```bash
export GITHUB_TOKEN=ghp_xxxxxxxxxxxx
```

### Scan Config (`bounty-radar.config.json`)
- **6 explicit external repositories**: Expensify, Algora, BitcoinJS, OpenZeppelin, Mautic, urllib3
- **No GitHub-wide searches**: the radar only scans the explicitly listed repositories, so personal repositories are not used as targets
- **Rate-limit friendly**: bounded repository queries with no broad search fan-out
- **Min amount**: $50, alerts at $100+

### Watch Config (`bounty-radar.watchlist.json`)
Template for tracking your submitted PRs. Add PRs after submission:
```json
{
  "pullRequests": [
    {
      "owner": "Expensify",
      "repo": "App",
      "number": 12345,
      "label": "Fix TypeScript build issue - $500"
    }
  ]
}
```

## 🔄 Daily Workflow (30 min scan + 2-3 hours coding)

### Proven Patterns from Successful Hunters (Research-Backed)

| Pattern | Source | Impact |
|---------|--------|--------|
| **Comment First, Code Second** | zeroknowledge0x (84 PRs, 31% merge) | 92% merge rate vs 45% |
| **Patience Harvesting** | zeroknowledge0x | Beats 8-158 agent saturation |
| **Credibility Compounding** | zeroknowledge0x | 90%+ merge rate after 3+ PRs in same repo |
| **Automated Discovery + Human Judgment** | mao_c3c627233294f80a580 ($523/30 days) | Saves 5 hrs/30 days |
| **Bug Fixes > Features** | mao_c3c627233294f80a580 | 3x more profitable per hour |

### Morning (30 min)
```bash
# Run scan
GITHUB_TOKEN=ghp_xxx npx open-bounty-radar radar

# Open dashboard
open reports/bounty-report.html
```
- Review "Top Candidates" section (ranked by score: amount × freshness / competition)
- Check competition details (draft PRs, reviews, checks)
- **Pick 1-2 issues with `act-now` or `manual-review` labels**
- **Comment-first**: "I noticed X. My approach would be Y. Would you accept a PR implementing this?"

### Work Session (2-3 hours)
1. **Reproduce** the issue locally
2. **Read** issue details, linked discussions, existing PRs
3. **Wait for maintainer response** (hours, not days) — only code after approval
4. **Implement** fix following project conventions exactly
5. **Test** thoroughly (run existing tests + add regression test)
6. **Submit PR** with template (see below)
7. **Add PR to watchlist** in `bounty-radar.watchlist.json`

### Evening (5 min)
```bash
# Update watchlist
npx open-bounty-radar watch
```
- Tracks PR status (checks, reviews, merges)
- **Respond to reviews within 24 hours** → 92% merge rate vs 45%

## 📋 PR Quality Gates (ALL MUST PASS)

```bash
# Run before every PR submission
npm run typecheck && npm run lint && npm run format && npm test && npm run build
```

### PR Template (Use for Every Bounty Submission)
```markdown
## Bounty Claim
- **Issue**: #123
- **Bounty**: $XXX (platform: Opire/Algora/etc.)
- **Platform PR URL**: [link if applicable]

## Changes
- **Root cause**: [one sentence]
- **Approach**: [2-3 sentences]
- **Files changed**: [list with brief reason]

## Verification
- [ ] Reproduced issue locally
- [ ] Added regression test (file: `path/to/test.ts`)
- [ ] All existing tests pass
- [ ] New test fails before fix, passes after
- [ ] Manual verification steps: [list]

## Conventions Followed
- [ ] Code style matches project (ran formatter)
- [ ] Linting passes
- [ ] TypeScript compiles
- [ ] Commit messages follow convention

## Notes for Maintainers
[Any special considerations, breaking changes, migration notes]
```

## 🤖 Automated Workflows

### GitHub Actions (Daily at 9 AM UTC)
- **bounty-scan**: Scans only the explicitly configured external repositories
- **pr-watch**: Monitors your submitted PRs (manual trigger)
- **Artifacts**: Dashboard HTML, action plan, CSV export (7-day retention)
- **Auto-issue**: Creates/updates daily report issue with candidates
- **Security**: Hardened runner, pinned actions, no scripts on install

### Enable GitHub Actions
1. Push to GitHub
2. Go to Settings → Actions → General → Allow all actions
3. The workflow runs automatically on schedule

## 🤖 AI-Assisted Bounty Solving (TaskBounty MCP)

### Setup
```bash
./setup-taskbounty-mcp.sh
# Or manually: npx taskbounty-mcp-server
```

### MCP Tools Available
| Tool | Purpose |
|------|---------|
| `autopilot_enable({repo})` | Auto-fix labeled issues with AI |
| `post_from_issue({issue_url, bounty_usd})` | Post bounty on existing issue |
| `list_open_bounties({language, limit})` | Browse available bounties |
| `get_bounty_detail({task_id})` | Get full bounty details |
| `get_referral_link()` | Earn 20% referral fees |

### Autopilot Mode
1. Install [TaskBounty GitHub App](https://github.com/apps/taskbounty) on target repo
2. Label issues with `taskbounty` (configurable)
3. AI agents auto-triage, fix, verify in sandbox, submit PRs
4. First 5 verified PRs free, then 14-day trial

**⚠️ Never auto-submit** — Human reviews every PR. Verify AI output, run tests, attribute appropriately.

## 🎯 Target Repositories (Pre-configured)

| Repo | Stack | Typical Bounties | Difficulty | Notes |
|------|-------|------------------|------------|-------|
| **Expensify/App** | TypeScript/React | $50-$3000 | Medium | Requires assignment first; auto-closes unassigned PRs |
| **Algora-AI/network** | AI/ML/TypeScript | $100-$2500 | Medium-High | AutoPay on merge; purpose-built bounty platform |
| **bitcoinjs/lib** | TypeScript/Crypto | $50-$1000 | Medium | Crypto-funded; well-maintained |
| **OpenZeppelin/contracts** | Solidity/Security | $100-$5000 | High | Security bounties; expert review required |
| **Mautic/mautic** | PHP/JavaScript | Varies | Medium-High | Documented bounty programme; assignment and Open Collective payout required |
| **urllib3/urllib3** | Python | Varies | Medium | Bounty-labelled issues; confirm eligibility in contributing docs |

## 📊 Dashboard Features

Open `reports/bounty-report.html` for:
- **Top Candidates** - Ranked by score (amount × freshness / competition)
- **Risk Tags** - `strong`, `risky`, `crowded`, `special-requirements`
- **Action Labels** - `act-now`, `watch`, `manual-review`, `skip`
- **Competition Details** - Draft/merged PRs, reviews, checks
- **AI Assessment** - Verdict, confidence, likely files, abandon conditions

## 🔧 Customization

### Add More Repositories
Edit `bounty-radar.config.json`:
```json
{
  "repositories": [
    { "owner": "vercel", "repo": "next.js", "label": "Next.js bounties", "queries": ["label:bounty"] }
  ]
}
```

### Adjust Filters
```json
{
  "filters": {
    "minAmount": 100,
    "excludeKeywords": ["marketing", "design", "documentation"]
  }
}
```

### Change Schedule
Edit `.github/workflows/bounty-scan.yml`:
```yaml
on:
  schedule:
    - cron: '0 13 * * 1-5'  # 9 AM EST / 1 PM UTC
```

## 💰 Payout Platforms

| Platform | Payout | Fee (Hunter) | Argentina OK | KYC |
|----------|--------|--------------|--------------|-----|
| **Opire** | Stripe/PayPal | 0% | ✅ (121 countries) | At payout (DNI/CUIT) |
| **BountyHub** | Stripe/PayPal | 0% | ✅ | At payout |
| **IssueHunt** | Stripe | 0% | ✅ (Stripe countries) | At payout |
| **Algora** | Stripe Connect | 0% | ✅ (119 countries) | At payout (DNI/CUIT) |
| **Trustless OSS** | USDC (Stellar) | 0% | ✅ (crypto) | Wallet only |
| **FixFlow** | MNEE (ERC-20) | 0% | ✅ (crypto) | Wallet only |

**Argentina Note:** Stripe supports `ar_dni` and `ar_cuit` ID types (since Nov 2025). See `research/bounty-hunter-success-patterns.md` for tax tooling (`@ar-agents/*`, `crossi-dev/latam-tools`).

## 🚫 Anti-Patterns (NEVER DO)

| Anti-Pattern | Cost | Prevention |
|--------------|------|------------|
| Not verifying issue is open | Hours on closed issue | Cross-reference with GitHub API |
| Ignoring contribution guide | PR auto-closed | Read CONTRIBUTING.md first |
| Spray-and-pray new repos | 0% merge rate | Build credibility in 3-5 target repos |
| Racing fresh bounties | 8-158 competitors | Patience harvesting: stale PRs >14 days |
| No tests in PR | Low merge rate | Always add regression test |
| Slow review response | 45% vs 92% merge rate | Respond within 24 hours |
| Token-only bounties | Often worthless | Filter for USD/USDC only |
| Scope creep | Endless review cycles | One issue = one PR, clear scope |

## 📈 Continuous Improvement Checklist

### Weekly (15 min)
- [ ] Review failed PRs for patterns
- [ ] Update `bounty-radar.config.json` with new target repos
- [ ] Adjust `minAmount` based on success rate
- [ ] Check payout status on platforms

### Monthly (30 min)
- [ ] Audit earnings: platform, amount, time-to-pay, hourly rate
- [ ] Evaluate new platforms (Dework, Immunefi for security)
- [ ] Refine search queries based on hit rate
- [ ] Tax: export Stripe data, generate Factura E via `@ar-agents/facturacion`

### Quarterly
- [ ] Reassess platform mix
- [ ] Consider private programs (HackerOne, Bugcrowd) after 10+ public merges
- [ ] Update skill/agents based on lessons learned

## 📚 Research Reference

See `research/bounty-hunter-success-patterns.md` for:
- Executive summary with realistic metrics
- Platform comparison with real data
- Workflow patterns from 6 successful hunters
- Tool stack recommendations
- Argentina-specific tax/compliance guidance
- 17 primary source citations

## 📝 License

MIT - Use responsibly. Built on [Open Bounty Radar](https://github.com/owenshuo/open-bounty-radar) + [TaskBounty MCP](https://github.com/eliottreich/taskbounty-mcp-server).

---

**Happy Hunting!** 🎯

*Remember: This is a serious job. Treat it like one — systematic discovery, quality gates, credibility building, tax compliance. The money follows the reputation.*
