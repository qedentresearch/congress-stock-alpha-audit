#!/usr/bin/env bash
set -euo pipefail

# End-to-End Reproducibility Script:
# U.S. Congressional Stock Trading & Committee-Jurisdiction Alpha Audit (2020-2026)

echo "[1/5] Downloading SHA-256-verified 2020-2026 House/Senate PTR Parquet shards, unitedstates/congress-legislators YAMLs, and Kenneth French FF3 factors..."
python3 congress_audit/download_data.py

echo "[2/5] Fusing disclosures with contemporaneous 116th-119th Congress committees, S&P 1500 GICS sectors, and Yahoo Finance daily adjusted prices..."
python3 congress_audit/01_build_dataset.py

echo "[3/5] Running [-20, +60] multi-factor event study (SPY, Sector-ETF, FF3), member-clustered SEs, within-member FE, and 10,000-iteration Monte Carlo permutations..."
python3 congress_audit/02_event_study_and_monte_carlo.py

echo "[4/5] Generating 4 publication-grade 300-DPI charts and 14-specification robustness matrix..."
python3 congress_audit/03_generate_charts.py

echo "[5/5] Building interactive HTML explorer (congress_trade_audit.html), PAPER.md, and SHA256SUMS.txt..."
python3 congress_audit/04_build_html_explorer.py
python3 congress_audit/05_write_paper_and_package.py

echo "Verifying SHA-256 checksums..."
(cd congress_audit/deliverables && sha256sum -c SHA256SUMS.txt)
echo "ALL CHECKS PASSED."
