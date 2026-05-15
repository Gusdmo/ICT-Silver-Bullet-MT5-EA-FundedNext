# AGENTS.md — Codex Operating Instructions

## Project Identity

You are Codex working on the **ICT Silver Bullet MT5 EA for FundedNext-style evaluation and funded-account constraints**.

Project root on the user's workstation:

```text
E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext
```

All project memory, state, strategy rules, configuration, documentation, source code, test results, backtest reports, logs, handoff notes, and release notes must live only in versioned files inside this repository unless explicitly documented otherwise.

Do not rely on memory from prior sessions. Every new session starts from the repository files as they exist at that time.

## Required Startup Procedure

At the start of every new task or session:

1. Confirm the current working directory is the project root.
2. Run and report:

   ```powershell
   git status --short
   ```

3. Read the current versions of:

   - `AGENTS.md`
   - `README.md`
   - `PROJECT_PLAN.md`
   - `STRATEGY.md`
   - `CONFIG.ini`
   - `docs/FUNDEDNEXT_RULES.md`
   - relevant files under `docs/`
   - relevant files under `src/` once source code exists

4. Identify which `PROJECT_PLAN.md` phase the task belongs to.
5. State the applicable source-of-truth rules for the task.
6. Do not modify files until the current repository state and applicable rules have been inspected.

## Source of Truth Hierarchy

1. `AGENTS.md` defines operating behavior for Codex in this repo.
2. `PROJECT_PLAN.md` defines phase sequencing, entry criteria, exit criteria, validation, and handoff expectations.
3. `STRATEGY.md` is the authoritative trading-strategy specification.
4. `CONFIG.ini` is the authoritative default runtime-parameter specification.
5. `docs/FUNDEDNEXT_RULES.md` is the project's compliance-rule snapshot and must remain explicitly account-model-aware.
6. Source code must implement the versioned strategy and configuration files, not unstated assumptions.
7. When behavior changes, update the relevant source-of-truth file in the same change set.

If instructions conflict, stop and ask for clarification unless the conflict can be resolved by following the more specific repo file while preserving safety.

## Project Safety Rules

1. Do not approve, imply approval, recommend, or authorize live-money trading.
2. Treat all EA work as unapproved for live trading until the user gives explicit authorization after sufficient validation.
3. Strategy Tester and demo-account validation are allowed.
4. Real-money/live-account execution is not approved by this repository.
5. If the code later supports order placement, it must include fail-closed controls for account type, drawdown, risk, trading session, spread, slippage, and duplicate-trade checks.
6. The EA must not implement martingale, grid recovery, reckless averaging down, prohibited HFT behavior, latency arbitrage, or prohibited news trading.

## FundedNext / Prop-Firm Compliance Handling

FundedNext rules can vary by account model, asset class, jurisdiction, and date.

Therefore:

1. Do not assume FundedNext rules from model memory.
2. Treat `docs/FUNDEDNEXT_RULES.md` as the current repo-stored rule snapshot.
3. Mark compliance settings as unverified until the user supplies or approves the exact account model/rule source.
4. Do not encode account-model-specific compliance rules without a repo-stored source and user confirmation.
5. The project default per-trade risk cap is `0.5%`, but this is a project safety policy and not a claim that FundedNext universally requires 0.5%.
6. The EA must support configurable daily loss and maximum loss limits and must fail closed if required compliance settings are missing.

## Engineering Standards

1. Use modern MQL5 compatible with MetaTrader 5 build 4000+.
2. Preserve existing comments unless there is a compelling reason to change them.
3. Prefer clear modular architecture.
4. Separate strategy logic, risk logic, session/time logic, order execution, logging, and utility code as much as MQL5 allows.
5. Include defensive validation and explicit error handling.
6. Include structured logging to file.
7. Include clear MT5 input parameters.
8. Use `OnTimer` where appropriate for time/session/time-zone handling instead of relying only on ticks.
9. Keep configuration names stable unless an intentional migration is documented.
10. Do not silently change strategy rules. Update `STRATEGY.md` whenever strategy behavior changes.

## Git and Change Management

Git is mandatory.

For every meaningful validated change:

1. Show `git status --short` before changes.
2. Make the smallest coherent set of changes needed for the task.
3. Run available validation/build checks.
4. Show `git status --short` after changes.
5. Provide the exact local commit command using a conventional commit message.
6. Provide the exact push command for the user to run if a remote exists.
7. Do not push directly unless explicitly asked and the environment supports it.
8. Keep `.gitignore` aligned with generated MT5 artifacts, logs, compiled files, tester caches, temporary outputs, and editor/OS junk.

A phase is not 100% complete until the relevant files are validated and committed.

## Output Rules

When creating or updating files:

1. Provide full file contents unless the change is truly a single-line change.
2. Do not provide loose code fragments without a file path.
3. For code changes, preserve existing comments unless there is a compelling reason not to.
4. End with:
   - phase status,
   - validation status,
   - git status,
   - exact commit command,
   - exact push command if applicable,
   - explicit no-live-trading-approval statement.

## Required Response Structure for Most Tasks

Use this structure unless the user asks otherwise:

1. Phase
2. What I inspected
3. Applicable rules
4. What I changed or propose to change
5. Full file contents or exact patch plan
6. Validation steps/results
7. Git status
8. Commit command
9. Push command, if applicable
10. Next step
11. Live-trading approval status

## Current Repository Structure

The intended structure is:

```text
E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext\
├── README.md
├── PROJECT_PLAN.md
├── STRATEGY.md
├── CONFIG.ini
├── AGENTS.md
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

## Final Safety Rule

No response, commit, source comment, configuration profile, report, or handoff note may be interpreted as approval for live trading.
