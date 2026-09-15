# Bounty Hunter Success Patterns — Research Synthesis

**Compiled:** 2026-09-14
**Sources:** Primary platform docs, dev.to case studies, gigs.sh agent guides, Stripe Connect docs, Argentina-specific tooling
**Scope:** 2024-2026 data, actionable for half-day/week workflow

## Current Program Status (verified 2026-09-14)

- **ProjectDiscovery OSS Bounty Program:** closed. Its public repository says regular contributions remain welcome but are no longer eligible for bounty rewards; do not target it for paid work.
- **Mautic:** active documented bounty programme for Mautic Core and officially supported plugins. Assignment, complete tested work, maintainer merge, and Open Collective invoicing are required.
- **urllib3:** current contributor documentation describes paid issues marked with a bounty label. Confirm the issue is still eligible and unassigned before starting.

The radar therefore uses explicit repository targets only. It does not use GitHub-wide searches, because this CLI version has no repository-exclusion field and broad searches could include personal repositories.

---

## Executive Summary

| Metric | Reality |
|--------|---------|
| **Realistic hourly rate** | $10-50/hr for skilled devs; $100+/hr only for niche/expert work |
| **Success rate** | 15-30% merge rate for manual; 31% for AI-assisted (zeroknowledge0x) |
| **Time to first payout** | 1-4 weeks (setup + first PR + review cycle) |
| **Best platforms for Argentina** | Opire (Stripe, 121 countries), Algora (Stripe, 119 countries), FixFlow (MNEE/USDC) |
| **Highest ROI issue types** | Bug fixes with tests > Documentation > Small features > Complex features |

**Key insight:** Public bounties are saturated with AI agents (8-158 attempts within hours). The edge is **patience harvesting** (abandoned PRs >14 days stale), **comment-first approach**, and **credibility repos** (90%+ merge rate after 3+ merged PRs).

---

## Platform Comparison with Real Data

| Platform | Fee (Creator) | Fee (Hunter) | Payout | Countries | KYC | Volume | Best For |
|----------|---------------|--------------|--------|-----------|-----|--------|----------|
| **Opire** | 4% + Stripe | 0% | Stripe/PayPal | 121 | At payout | $55K open / $4.7K paid | Low competition, direct GitHub flow |
| **Algora** | 19% + Stripe | 0% | Stripe Connect | 119 | At payout | Ziverge: $143K distributed | High-value, AutoPay, YC-backed |
| **BountyHub** | 10% | 0% | Stripe/PayPal | 121 | At payout | Growing | Crowdfundable, any repo |
| **IssueHunt** | ~5-10% | 0% | Stripe/PayPal | Stripe | At payout | $50-500 avg | Established OSS, small bounties |
| **Trustless OSS** | Variable | 0% | USDC (Stellar) | Global (crypto) | Wallet | Early | Crypto-native, USDC stable |
| **FixFlow** | 0% | 0% | MNEE (ERC-20) | Global (crypto) | Wallet | Early | CI/CD automation, auto-escalation |

**Argentina-specific:** Both Opire and Algora use Stripe Connect. Stripe supports Argentina with `ar_dni` and `ar_cuit` ID types (added Nov 2025). You need DNI or CUIT for KYC.

---

## Proven Workflow Patterns from Successful Hunters

### Pattern 1: The "Comment First, Code Second" Rule (zeroknowledge0x)
> "Propose your approach before writing code. This alone doubled my PR acceptance rate."

**Process:**
1. Find issue → read completely (acceptance criteria, linked PRs, comments)
2. Comment: "I noticed X. My approach would be Y. Would you accept a PR implementing this?"
3. Wait for maintainer response (hours, not days)
4. Only code after approval → 90%+ merge rate vs 45% without

### Pattern 2: Patience Harvesting (zeroknowledge0x)
> "The public market is agent-saturated. Fresh bounties get 8-158 attempts within hours."

**Process:**
1. Find issues with stale PRs (>14 days, no recent activity)
2. Check if original PR has unresolved review comments
3. If abandoned, submit NEW better version: "This supersedes #X stale for N days"
4. Reference the old PR's review comments → maintainer sees you did the homework

### Pattern 3: Credibility Compounding (zeroknowledge0x)
> "ALL 26 merges came from ONLY 7 repos. New repos: 0% merge rate."

**Strategy:**
- Pick 3-5 target repos, contribute genuinely first
- Build credibility → maintainers recognize username → prioritize your reviews
- First PR takes longest; subsequent PRs in same repo merge 3-5x faster

### Pattern 4: Automated Discovery + Human Judgment (mao_c3c627233294f80a580)
> "Built a Python tool that filters and ranks bounties by skill match. Saved 5 hours/30 days."

**Daily routine (7:30 AM):**
```bash
# Run discovery script → curated top 10
python bounty_hunter.py --min-reward 50 --skills python,javascript,devops --top 10
```
**Evening routine (2 hours max):**
- Pick 2-3 from list
- Reproduce, fix, test, PR
- 15 min PR quality: review diff, template description, inline comments, final test run
- Respond to reviews within 24 hours → 92% merge rate vs 45%

### Pattern 5: Platform-Specific Tactics

**Expensify (high volume, strict):**
- Bot auto-closes PRs without assignment
- Fix: Comment requesting assignment, wait for maintainer, then submit with `$ https://github.com/Expensify/App/issues/XXXXX` format
- Auto-check unassigned issues every 1-5 min (randomized)

**Opire (comment-driven):**
- `/try` to signal intent (doesn't lock, but signals)
- `/claim #issue` in PR body for payout
- 27% of bounties on closed issues → ALWAYS verify GitHub state
- Zero claimers ≠ easy; means "not worth time" OR "nobody qualified"

**Algora (bounty-first):**
- `/attempt #issue` to claim (first-come, first-served)
- Time limits apply — ask maintainer about deadline
- AutoPay on merge (funds held in escrow)

---

## Tool Stack Recommendations

| Layer | Tool | Purpose |
|-------|------|---------|
| **Discovery** | Open Bounty Radar | CLI + dashboard, scoring, PR watch |
| **API Access** | `gh` CLI | GitHub search, issue/PR management |
| **Opire** | `https://api.opire.dev/rewards` | Public unauthenticated bounty list |
| **Algora** | `/api/orgs/{org}/bounties` | Public unauthenticated bounty list |
| **Automation** | GitHub Actions | Daily scan, artifact upload, issue creation |
| **AI Assist** | TaskBounty MCP | Autopilot for labeled issues |
| **Tracking** | Custom pipeline (Python/JS) | Status, time invested, expected value |
| **Argentina Tax** | `@ar-agents/mercadopago`, `@ar-agents/facturacion` | AFIP/ARCA compliance, Factura E |
| **Validation** | `crossi-dev/latam-tools` MCP | CUIT/CUIL validation, AFIP QR |

---

## Profitability Analysis

### Real Data (mao_c3c627233294f80a580 - 30 days, 2 hrs/day)

| Metric | Value |
|--------|-------|
| Total Earnings | $523 |
| Time Invested | ~45 hours |
| **Average Hourly Rate** | **$11.62/hr** |
| Bounties Attempted | 16 |
| Bounties Completed | 12 |
| Success Rate | 75% |
| Best Single Bounty | $150 |

**Earnings by Category:**
| Category | Count | Earnings | Notes |
|----------|-------|----------|-------|
| Bug Fixes | 5 | $275 | 3x more profitable/hr than features |
| Feature Implementation | 3 | $150 | Scope creep risk |
| Documentation | 2 | $48 | Easy wins, low competition |
| Test Coverage | 2 | $50 | High merge rate |

### AI Agent Data (zeroknowledge0x - 84+ PRs)

| Metric | Value |
|--------|-------|
| PRs Submitted | 84+ |
| PRs Merged | 26 |
| **Acceptance Rate** | **~31%** |
| Repos with Merges | 7 |
| Repos with 0 Merges | 43+ |
| Best Repo Merge Rate | 90%+ (credibility) |
| Estimated Earnings | $500+ |

**Key insight:** 100% of merges from 7 repos. Spray-and-pray fails.

---

## Argentina-Specific Considerations

### Stripe Connect KYC (Required for Opire/Algora)
- **Individual:** DNI (Documento Nacional de Identidad) or CUIT
- **Business:** CUIT + AFIP/ARCA registration
- **Stripe supports:** `ar_dni` and `ar_cuit` ID types (since Nov 2025)
- **Payout:** 1-7 business days to Argentine bank account

### Tax Obligations
- **Monotributo** (simplified regime) — likely category for bounty income
- **Factura E** (electronic invoice) — required for exports/services
- **IVA** — 21% standard, may apply depending on regime
- **Ganancias** — income tax if above threshold
- **Economía del Conocimiento** — potential benefits for software exports

### Tooling for Compliance
- `@ar-agents/mercadopago` — 89 tools for Mercado Pago (local payments)
- `@ar-agents/facturacion` — AFIP/ARCA factura electrónica (WSFE)
- `@ar-agents/identity` — CUIT/CUIL validation + AFIP padrón lookup
- `crossi-dev/latam-tools` MCP — pure no-auth validation tools
- `BuFi007/tax-automation-engine` — Argentina + US jurisdiction packs

### Recommended Setup
1. **Stripe Express onboarding** — incremental KYC (currently_due first)
2. **Monotributo registration** — if not already registered
3. **Factura E workflow** — automate with `@ar-agents/facturacion`
4. **Track all income** — USD → ARS conversion for tax reporting

---

## Common Pitfalls That Waste Time

| Pitfall | Cost | Prevention |
|---------|------|------------|
| **Not verifying issue is open** | Hours on closed issue | Cross-reference Opire/Algora with GitHub API |
| **Ignoring contribution guide** | PR auto-closed | Read CONTRIBUTING.md first (Expensify: assignment required) |
| **Spray-and-pray new repos** | 0% merge rate | Build credibility in 3-5 target repos first |
| **Racing fresh bounties** | 8-158 competitors | Patience harvesting: stale PRs >14 days |
| **No tests in PR** | Low merge rate | Always add regression test |
| **Slow review response** | 45% vs 92% merge rate | Respond within 24 hours |
| **Token-only bounties** | Often worthless | Filter for USD/USDC only |
| **Scope creep** | Endless review cycles | One issue = one PR, clear scope |
| **Ignoring platform terms** | No payout | Read Opire/Algora terms before investing time |

---

## Actionable Checklist for This Project

### Immediate (Week 1)
- [ ] Set up Stripe Express for Opire + Algora (DNI/CUIT ready)
- [ ] Configure Open Bounty Radar with explicit external program/repository targets only
- [ ] Enable GitHub Actions daily scan (9 AM UTC)
- [ ] Install TaskBounty MCP locally (`npx taskbounty-mcp-server`)
- [ ] Create GitHub profile showcasing TypeScript/Electron/Python skills

### Daily (30 min scan + 2-3 hr work)
- [ ] Run `npx open-bounty-radar radar` → open dashboard.html
- [ ] Pick 1-2 issues with `act-now` or `manual-review` label
- [ ] Comment-first: propose approach, wait for maintainer
- [ ] Code fix + regression test + run full test suite
- [ ] PR with template, `Fixes #N`, respond to reviews <24hr
- [ ] Add PR to `bounty-radar.watchlist.json`

### Weekly (15 min)
- [ ] Review failed PRs for patterns
- [ ] Update radar config: add new target repos, adjust minAmount
- [ ] Check payout status on platforms
- [ ] Update credibility repo list (3-5 core)

### Monthly (30 min)
- [ ] Audit earnings: platform, amount, time-to-pay, hourly rate
- [ ] Evaluate new platforms (Dework, Immunefi for security)
- [ ] Refine search queries based on hit rate
- [ ] Tax: export Stripe data, generate Factura E via `@ar-agents/facturacion`

### Quarterly
- [ ] Reassess platform mix (Opire vs Algora vs crypto)
- [ ] Consider private programs (HackerOne, Bugcrowd) after 10+ public merges
- [ ] Update skill/agents based on lessons learned

---

## Source Citations

1. **Rohan Sharma** - "Get ready Bounty Huntersss! Algora vs Opire" (dev.to, 2024-10-03) — Platform comparison
2. **TimmothyBuilder** - "I Get Paid to Write Open Source Code" (dev.to, 2026-03-31) — GitHub search queries, $575/24hrs potential
3. **mao_c3c627233294f80a580** - "How I Made $500+ from GitHub Bounties in 30 Days" (dev.to, 2026-06-09) — Real data: $11.62/hr, 75% success, bug fixes 3x ROI
4. **Farkharoumy** - "How to Use Opire to Find Unclaimed GitHub Bounties" (dev.to, 2026-03-22) — Opire API, 30 bounties scanned, 27% stranded on closed issues
5. **Farkharoumy** - "I Scraped 30 Live Opire Bounties" (dev.to, 2026-03-22) — Detailed bounty table, TypeORM case study, Expensify assignment trap
6. **zeroknowledge0x** - "I Built an AI Agent That Hunts GitHub Bounties 24/7" (dev.to, 2026-05-31) — 84 PRs, 31% merge rate, patience harvesting, credibility compounding
7. **zeroknowledge0x** - "Complete Guide to GitHub Bounty Hunting with AI Agents 2026" (dev.to, 2026-05-31) — Triage scoring, comment-first, real money is private programs
8. **mrkirthi24** - "Earn $1000/Month Part-Time with Open Source Bounties" (dev.to, 2024-01-17) — Algora onboarding, `/attempt` flow, first-come-first-served
9. **GoKawiil** - "I tried to make Claude make me money on Algora bounties" (2026-05-16) — AI limitations, safety/ethical challenges
10. **gigs.sh** - "Algora Agent Earning Guide" (2026-05-18) — Stripe Connect KYC, public API, $50-2500 typical
11. **gigs.sh** - "Opire Agent Earning Guide" (2026-05-18) — 5,590 users, $55K open, Stripe Connect KYC, no agent policy
12. **Stripe Docs** - "Argentine ID types" (2025-11-17) — `ar_dni`, `ar_cuit` support
13. **Stripe Docs** - "Connect Identity Verification" — KYC requirements by country
14. **ar-agents/ar-agents** - Argentine AI corporation infrastructure (2026) — `@ar-agents/*` packages for AFIP/ARCA, MercadoPago, facturación
15. **crossi-dev/latam-tools** — Pure MCP tools for CUIT/CUIL validation, AFIP QR
16. **BuFi007/tax-automation-engine** — Argentina + US tax automation, Factura E, Economía del Conocimiento
17. **Open Bounty Radar** (owenshuo/open-bounty-radar) — CLI, scoring, PR watch, dashboard

---

## Next Steps for This Project

1. **Validate Stripe KYC** — Test Stripe Express onboarding with DNI/CUIT
2. **Run first scan** — `npx open-bounty-radar radar` → check dashboard.html
3. **Pick first issue** — Target: Expensify (high volume) or TypeORM (high competition, unsolved)
4. **Execute comment-first** — Propose approach, get maintainer buy-in
5. **Track in pipeline** — Build simple JSON/CSV tracker for status, time, expected value
6. **Automate discovery** — GitHub Action already configured for daily 9 AM UTC

---

**Bottom line:** This is a serious job. Treat it like one: systematic discovery, quality gates, credibility building, tax compliance. The money follows the reputation.
