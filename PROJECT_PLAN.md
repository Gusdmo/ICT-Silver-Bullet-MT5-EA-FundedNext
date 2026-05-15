# PROJECT_PLAN.md — ICT Silver Bullet MT5 EA Roadmap

## Project Objective

Build a production-grade MetaTrader 5 Expert Advisor that implements the ICT Silver Bullet strategy as defined in `STRATEGY.md`, with configurable risk controls and FundedNext-style prop-firm protection logic, while maintaining all project state in versioned repository files.

## Non-Negotiable Constraints

1. No live-trading approval is granted by this project.
2. Strategy Tester and demo validation must precede any consideration of live-money use.
3. `STRATEGY.md` is the strategy source of truth.
4. `CONFIG.ini` is the default parameter source of truth.
5. `docs/FUNDEDNEXT_RULES.md` is the compliance-rule snapshot and must remain explicitly account-model-aware.
6. A phase is not complete until relevant files are validated and committed.
7. Generated MT5 artifacts, caches, and local terminal outputs must not pollute source control.

## Scope

In scope:

- MQL5 Expert Advisor development.
- Strategy specification.
- Configurable risk controls.
- Configurable session handling.
- FundedNext-style compliance guards.
- Structured logging.
- Strategy Tester backtesting.
- Optimization and robustness testing.
- Demo-forward-testing readiness documentation.

Out of scope until explicitly approved:

- Live trading.
- Real-money account deployment.
- Unsupported broker-specific hacks.
- Latency arbitrage.
- Prohibited HFT behavior.
- Martingale, grid recovery, or reckless averaging.
- Reverse engineering of proprietary systems.

## Phase 0 — Repository Bootstrap

### Goal

Create the durable repository structure and source-of-truth documentation before any EA code is written.

### Deliverables

- `AGENTS.md`
- `README.md`
- `PROJECT_PLAN.md`
- `STRATEGY.md`
- `CONFIG.ini`
- `docs/FUNDEDNEXT_RULES.md`
- `.gitignore`
- folder structure
- optional bootstrap script

### Entry Criteria

- User has confirmed project root.
- No MQL5 source code is required yet.

### Exit Criteria

- Files exist in the project root.
- Git repository is initialized.
- `git status --short` has been reviewed.
- Bootstrap files are committed.

### Validation

- Manual review of all documentation.
- Confirm `.gitignore` does not ignore required source/config/docs files.
- Confirm no live-trading approval is present.

### Commit Expectation

```powershell
git add .
git commit -m "chore: bootstrap ICT Silver Bullet MT5 EA project"
```

## Phase 1 — Strategy Specification Lockdown

### Goal

Turn the draft strategy into precise, machine-implementable rules.

### Deliverables

Updated `STRATEGY.md` defining:

- swing-high detection
- swing-low detection
- liquidity-pool definitions
- liquidity sweep rules
- displacement candle threshold
- BOS rules
- CHoCH rules
- FVG rules
- Fibonacci displacement leg rules
- order-block rules
- entry confirmation rules
- stop-loss placement
- target selection
- partial close behavior
- trailing-stop behavior
- invalidation rules
- no-trade rules
- chart timeframe responsibilities
- multi-symbol handling assumptions

### Entry Criteria

- Phase 0 committed.
- User agrees that strategy ambiguity must be resolved or explicitly documented.

### Exit Criteria

- All known ambiguities are resolved or tracked as TODOs.
- `STRATEGY.md` is detailed enough to implement without guessing.
- User has reviewed the strategy spec.

### Validation

- Read-through against each strategy component.
- Confirm every strategy rule has an implementable definition or explicit TODO.

### Commit Expectation

```powershell
git add STRATEGY.md
git commit -m "docs: lock down initial Silver Bullet strategy specification"
```

## Phase 2 — EA Architecture Skeleton

### Goal

Create the initial EA file and module boundaries without prematurely implementing full trading logic.

### Deliverables

- `src/SilverBulletEA.mq5`
- initial event handlers:
  - `OnInit`
  - `OnDeinit`
  - `OnTick`
  - `OnTimer`
- input declarations matching `CONFIG.ini`
- fail-closed initialization checks
- placeholders for:
  - configuration
  - logging
  - session handling
  - risk controls
  - signal detection
  - execution
  - trade management

### Entry Criteria

- Phase 1 substantially complete or ambiguity deliberately accepted.
- MQL5 source file creation approved.

### Exit Criteria

- EA skeleton compiles or has a documented compile plan if local MetaEditor is unavailable.
- No real order placement before risk and compliance gates are implemented.
- Logging and fail-closed design are stubbed.

### Validation

- Static review.
- MetaEditor compile when possible.
- Confirm no live-trading approval.

### Commit Expectation

```powershell
git add src/SilverBulletEA.mq5
git commit -m "feat: add initial EA architecture skeleton"
```

## Phase 3 — Configuration and Logging System

### Goal

Implement reliable parameter representation and structured logging.

### Deliverables

- MT5 input panel variables.
- Internal config validation.
- Structured file logging.
- Setup decision logging.
- Error logging.
- Optional screenshot-reference placeholders.

### Entry Criteria

- Phase 2 skeleton exists.

### Exit Criteria

- Invalid config fails closed.
- Logs are written in a predictable location.
- Every major decision point can be traced.

### Validation

- Compile.
- Strategy Tester dry run where feasible.
- Logging path review.

### Commit Expectation

```powershell
git add .
git commit -m "feat: add configuration validation and structured logging"
```

## Phase 4 — Time, Session, and Calendar Engine

### Goal

Implement kill-zone enforcement and calendar restrictions.

### Deliverables

- New York time conversion mode.
- DST handling mode.
- Silver Bullet kill-zone checks.
- Weekend blocking.
- Manual holiday/news block windows or placeholders.
- OnTimer-driven session state updates.

### Entry Criteria

- Phase 3 config/logging exists.

### Exit Criteria

- EA trades only during enabled kill zones.
- Time conversion behavior is logged.
- Weekends are blocked.
- Undefined calendar state fails closed if configured to require verification.

### Validation

- Unit-style function checks where feasible.
- Strategy Tester time-window tests.
- Log review.

### Commit Expectation

```powershell
git add .
git commit -m "feat: add time session and calendar guard engine"
```

## Phase 5 — Risk and Prop-Firm Protection Engine

### Goal

Implement account-protection and prop-firm risk controls before full signal execution.

### Deliverables

- Per-trade risk calculation.
- Daily loss protection.
- Maximum loss protection.
- Floating equity drawdown protection.
- Consecutive-loss control.
- Max trades per day.
- Spread limit.
- Slippage limit.
- Duplicate trade prevention.
- Duplicate magic-number safeguards.
- Fail-closed behavior for unverified compliance config.

### Entry Criteria

- Phase 4 session handling exists.

### Exit Criteria

- EA cannot place orders unless risk checks pass.
- Risk and compliance decisions are logged.
- Missing critical limits block trading.

### Validation

- Compile.
- Simulated risk boundary tests where possible.
- Strategy Tester forced-failure scenarios where feasible.

### Commit Expectation

```powershell
git add .
git commit -m "feat: add risk and prop firm protection engine"
```

## Phase 6 — Market Structure Engine

### Goal

Implement market-structure detection required for the strategy.

### Deliverables

- Swing detection.
- Buy-side liquidity mapping.
- Sell-side liquidity mapping.
- Liquidity sweep detection.
- Displacement candle detection.
- BOS detection.
- CHoCH detection.

### Entry Criteria

- Phase 5 safety gates exist.

### Exit Criteria

- Market-structure output is deterministic and logged.
- Edge cases are documented.
- No order placement occurs solely from partial structure detections.

### Validation

- Compile.
- Visual chart review.
- Strategy Tester logs on known scenarios where possible.

### Commit Expectation

```powershell
git add .
git commit -m "feat: add market structure detection engine"
```

## Phase 7 — ICT Setup Engine

### Goal

Assemble full strategy setup qualification.

### Deliverables

- FVG detection.
- Fibonacci retracement confluence.
- Order-block confluence if enabled.
- 1-minute / 3-minute confirmation candle logic.
- Complete setup state machine.
- Setup invalidation rules.

### Entry Criteria

- Phase 6 structure engine exists.

### Exit Criteria

- Complete setup qualification is deterministic.
- Setup decisions are logged.
- No incomplete setup can trigger execution.

### Validation

- Compile.
- Chart review.
- Strategy Tester logging review.

### Commit Expectation

```powershell
git add .
git commit -m "feat: add ICT setup qualification engine"
```

## Phase 8 — Execution and Trade Management Engine

### Goal

Implement safe order placement and trade management.

### Deliverables

- Market entries if enabled.
- Limit entries if enabled.
- Stop-loss placement.
- Take-profit placement.
- Partial close.
- Structure-based trailing.
- Order modification safety checks.
- Position reconciliation.

### Entry Criteria

- Phase 7 setup qualification exists.
- Phase 5 risk engine is active and fail-closed.

### Exit Criteria

- Orders are placed only when all gates pass.
- Every order has stop-loss logic.
- Every order decision is logged.
- Strategy Tester can exercise execution.

### Validation

- Compile.
- Strategy Tester smoke test.
- Log review.
- Check order comments and magic numbers.

### Commit Expectation

```powershell
git add .
git commit -m "feat: add execution and trade management engine"
```

## Phase 9 — Compilation and Static Validation

### Goal

Achieve clean compile and static validation.

### Deliverables

- Compile report.
- Warning/error remediation.
- Source review.
- Validation notes.

### Entry Criteria

- Phases 2–8 implementation exists.

### Exit Criteria

- MetaEditor compile succeeds.
- Warnings are resolved or explicitly justified.
- No safety blockers remain.

### Validation

- Compile in MetaEditor.
- Review generated files and `.gitignore`.
- Confirm no compiled artifacts are committed.

### Commit Expectation

```powershell
git add .
git commit -m "fix: resolve compile and static validation issues"
```

## Phase 10 — Strategy Tester Baseline Backtests

### Goal

Establish baseline behavior before optimization.

### Deliverables

- Baseline reports under `backtests/`.
- Parameter files when useful.
- Run notes documenting symbol, timeframe, broker data, spread, dates, and assumptions.
- Defect list.

### Entry Criteria

- Phase 9 clean compile.

### Exit Criteria

- Baseline runs complete for selected symbols.
- Results are documented without overstating profitability.
- Defects are triaged.

### Validation

- Review reports.
- Confirm reproducibility metadata.
- Confirm no optimization claims yet.

### Commit Expectation

```powershell
git add backtests docs
git commit -m "test: add baseline strategy tester results"
```

## Phase 11 — Optimization and Robustness Testing

### Goal

Optimize responsibly without overfitting.

### Deliverables

- Optimization plan.
- In-sample/out-of-sample split.
- Spread sensitivity tests.
- Slippage sensitivity tests.
- Multi-symbol tests.
- Conservative, moderate, and aggressive parameter profiles if justified.
- Overfitting risk notes.

### Entry Criteria

- Phase 10 baseline complete.

### Exit Criteria

- Optimized candidates are documented.
- Robustness checks are documented.
- No unsupported profitability claims.

### Validation

- Compare out-of-sample and sensitivity performance.
- Review degradation behavior.
- Confirm risk limits remain active.

### Commit Expectation

```powershell
git add backtests docs CONFIG.ini
git commit -m "test: add optimization and robustness results"
```

## Phase 12 — Demo Forward Testing Readiness

### Goal

Prepare for demo-only forward testing.

### Deliverables

- Demo deployment checklist.
- Demo-only config profile.
- Monitoring checklist.
- Log review process.
- Stop conditions.
- Required observation period.

### Entry Criteria

- Robustness testing supports demo validation.

### Exit Criteria

- Demo deployment can be performed safely.
- No live-trading approval is implied.
- Monitoring procedure is documented.

### Validation

- Checklist review.
- Fail-closed control review.
- Demo account restrictions confirmed.

### Commit Expectation

```powershell
git add docs CONFIG.ini
git commit -m "docs: add demo forward testing readiness checklist"
```

## Phase 13 — Release Packaging and Handoff

### Goal

Package a versioned release candidate for review.

### Deliverables

- Release notes.
- Handoff zip or documented artifact bundle.
- Validated config profiles.
- Known issues.
- No-live-trading statement.
- Clean git status.

### Entry Criteria

- Demo-readiness criteria met.

### Exit Criteria

- Release candidate is reproducible.
- All artifacts are versioned or intentionally excluded.
- Clean working tree.

### Validation

- Final documentation review.
- Git status clean.
- Artifact hash manifest if applicable.

### Commit Expectation

```powershell
git add .
git commit -m "chore: package release candidate handoff"
```

## Progress Reporting Rule

Every future Codex task should report:

- current phase,
- current phase completion percentage,
- overall project completion percentage,
- validation status,
- commit status,
- explicit no-live-trading-approval statement.

Do not report a phase as 100% complete until relevant files are validated and committed.
