# ICT Silver Bullet MT5 EA — FundedNext-Oriented Project

## Purpose

This repository is the source of truth for building a MetaTrader 5 Expert Advisor that implements the ICT Silver Bullet strategy as defined in `STRATEGY.md`, with risk and compliance controls intended for FundedNext-style prop-firm challenge and funded-account constraints.

This project is not live-trading approved.

The intended validation sequence is:

1. Documentation and strategy specification.
2. EA architecture and safety scaffolding.
3. Compile validation.
4. Strategy Tester baseline backtests.
5. Robustness and optimization testing.
6. Demo-account forward testing.
7. Further review before any live-money consideration.

## Important Safety Notice

This repository does not provide financial advice, legal advice, prop-firm compliance advice, or live-trading approval.

Any EA produced by this project must be treated as experimental and unapproved for live-money use until explicitly authorized by the user after sufficient validation.

## Platform

- MetaTrader 5
- MQL5
- Target compatibility: modern MT5 / MQL5 build 4000+
- Intended initial use: Strategy Tester and demo validation

## Strategy Source of Truth

The trading strategy is defined in:

```text
STRATEGY.md
```

Do not implement strategy behavior that is not present in `STRATEGY.md` unless the file is updated in the same change set.

## Configuration Source of Truth

Default runtime parameters are defined in:

```text
CONFIG.ini
```

Do not treat the defaults as optimized. They are initial conservative placeholders pending backtesting and optimization.

## Compliance Snapshot

FundedNext-oriented compliance assumptions are documented in:

```text
docs/FUNDEDNEXT_RULES.md
```

FundedNext rules may vary by account model, date, asset class, jurisdiction, and official terms. The user must verify the exact applicable rules before they are encoded as final compliance logic.

## Project Plan

The full phased roadmap is maintained in:

```text
PROJECT_PLAN.md
```

Every task should identify the phase it belongs to.

A phase is not complete until relevant files are validated and committed.

## Repository Structure

```text
ICT-Silver-Bullet-MT5-EA-FundedNext/
├── AGENTS.md
├── README.md
├── PROJECT_PLAN.md
├── STRATEGY.md
├── CONFIG.ini
├── .gitignore
├── src/
│   ├── README.md
│   ├── Indicators/
│   └── Utils/
├── docs/
│   ├── FUNDEDNEXT_RULES.md
│   ├── CODEX_INITIAL_PROMPT.md
│   ├── PHASE_1_STRATEGY_LOCKDOWN_PROMPT.md
│   ├── PHASE_2_EA_SKELETON_PROMPT.md
│   └── RESEARCH_NOTES.md
├── backtests/
├── logs/
├── handoff/
└── scripts/
```

## Local Setup

From PowerShell:

```powershell
$ProjectRoot = "E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext"
New-Item -ItemType Directory -Force -Path $ProjectRoot | Out-Null
Set-Location $ProjectRoot
git init
git status --short
```

If this package was unzipped somewhere else, copy its contents into:

```text
E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext
```

Then initialize git if needed.

## Initial Commit

After reviewing the files:

```powershell
git add .
git commit -m "chore: bootstrap ICT Silver Bullet MT5 EA project"
git status --short
```

## GitHub Remote

After creating an empty GitHub repository, add the remote:

```powershell
git branch -M main
git remote add origin https://github.com/<USERNAME>/<REPO>.git
git push -u origin main
```

Replace `<USERNAME>` and `<REPO>` with the actual GitHub account and repository name.

## Future Compile Instructions Placeholder

Compilation instructions will be completed in Phase 9 after the EA source file exists.

Expected later workflow:

1. Copy or symlink `src/SilverBulletEA.mq5` into the appropriate MT5 `MQL5\Experts\` location, or configure the repository to work directly from an MT5 development folder.
2. Compile in MetaEditor.
3. Fix all warnings and errors.
4. Commit validated source changes.
5. Store compile logs or summaries in the appropriate documentation or handoff location.

## Future Backtest Workflow Placeholder

Backtest reports should be stored under:

```text
backtests/
```

Generated heavy tester caches and local terminal artifacts should not be committed.

Summary reports, parameter files, and reproducibility notes should be committed when they are needed to support project decisions.

## No Live-Trading Approval

This project is not approved for live trading.
