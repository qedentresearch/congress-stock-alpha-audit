# Committee-Jurisdiction Alpha in US Congressional Equity Trading (2020–2026)

Non-partisan multi-factor financial-econometrics event study and 10,000-iteration permutation audit of **61,405 US House & Senate Periodic Transaction Report (PTR) equity trades (2020–2026)** across **587 public equities** and **240 Members of Congress**, matched to zero-lookahead 116th–119th standing committee rosters (`unitedstates/congress-legislators`) and Kenneth French Fama-French 3-Factor daily series.

## Key Verified Findings
- **Zero Aggregate Alpha:** Across all **30,881** equity purchases, equal-weighted 60-day SPY-adjusted CAR is **+0.176%** (member-clustered $t = +0.60$, $p = 0.5499$), and Fama-French 3-Factor CAR is **−0.133%**.
- **Significant Own-Committee Jurisdiction Alpha:** The **3,516** trades (`1,487` purchases) in stocks directly regulated by a member's *own primary standing committee* earn **+1.641%** 60-day SPY-adjusted CAR vs. **+0.101%** out-of-committee — a **+1.540%** spread ($p = 0.0110$).
- **Robustness Battery:** Persists after controlling for GICS/defense sector ETFs (**+1.251%**, $p = 0.0042$), Fama-French 3-Factor loadings (**+1.315%**, $p = 0.0122$), **within-member fixed effects** (**+1.274%**, $p = 0.0383$), deduplication (**+1.232%**, $p = 0.0016$), excluding the top-2 hyperactive SMA filers (**+1.040%**, $p = 0.0323$), and 10,000-iteration random-date ($p = 0.0002$) and committee-label ($p = 0.0002$) permutation audits.
- **Strictly Bipartisan:** Positive own-committee 60-day CAR across both parties (Democrats `+2.14%`; Republicans `+0.96%`), with late >45-day STOCK Act filings on both sides (`18.5%` R; `11.1%` D; `13.7%` overall).

## Contents
- `congress_trade_audit.html` — Interactive non-partisan Congressional trade & committee-alpha explorer
- `charts/` — Event-study CAR curves, Monte Carlo placebo audit, sector/disclosure, and robustness figures (`fig1`–`fig4`)
- `data/` — Audited CSV summary tables, daily CAR paths, robustness matrix, and JSON summary
- `PAPER.md`, `reproduce.sh`, & `SHA256SUMS.txt`

---

**Qedent Research** · https://witnessresearch.vercel.app · Founded by Aarav Shah
