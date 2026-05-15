# FundedNext Rules Snapshot — Project Compliance Notes

## Status

This file is an initial compliance placeholder and must be verified by the user against the exact current FundedNext account model before being relied upon.

This document is not legal advice, financial advice, or a complete prop-firm compliance opinion.

## Why This File Exists

FundedNext rules can vary by:

- account model,
- challenge type,
- funded account type,
- product type,
- region,
- date,
- official terms and help-center updates.

Therefore, this project must not hard-code compliance behavior from memory.

## Current Project Safety Defaults

The project default safety cap is:

```text
RiskPercentPerTrade = 0.50%
```

This is a project safety policy. It is not a claim that FundedNext universally requires 0.5% risk per trade.

## Required EA Compliance Capabilities

The EA must support configurable controls for:

1. Per-trade risk cap.
2. Daily loss limit.
3. Maximum loss limit.
4. Floating equity drawdown.
5. Consecutive loss control.
6. Maximum trades per day.
7. Stop-loss requirement.
8. Duplicate trade prevention.
9. Duplicate magic-number prevention across accounts.
10. Spread and slippage limits.
11. Weekend blocking.
12. Holiday/news blocking when configured.
13. Fail-closed behavior when required compliance settings are unverified.

## Prohibited Trading Behavior

The EA must not implement:

- martingale,
- grid recovery,
- reckless averaging down,
- prohibited HFT behavior,
- latency arbitrage,
- intentionally abusive prop-firm behavior,
- news trading when the configured news filter blocks trading.

## User Verification Required

Before compliance-sensitive code is finalized, the user must fill in or approve the following:

```text
FundedNext account model:
Account size:
Challenge or funded stage:
Daily loss limit:
Maximum loss limit:
Whether daily loss includes floating P/L:
Whether daily loss includes commissions/swap:
Server time used for daily reset:
Minimum trading days, if any:
Profit target, if any:
News trading restrictions:
Weekend holding restrictions:
Lot-size or exposure restrictions:
Consistency rules, if any:
Maximum number of accounts:
Copy trading restrictions:
EA/trade copier restrictions:
Any symbol-specific restrictions:
Any payout-specific restrictions:
Official rule source URL/date:
```

## Initial Account-Model Placeholders

These placeholders are intentionally not final:

```text
AccountModel = UNVERIFIED
DailyLossLimitPercent = 0.00
MaximumLossLimitPercent = 0.00
ComplianceRulesVerified = false
```

Until verified, the future EA should fail closed when compliance enforcement is required.

## Implementation Principle

Compliance logic must be configurable, transparent, and logged.

If a rule is ambiguous, the EA should prefer blocking trades rather than guessing.

## Live-Trading Approval Status

No live-trading approval has been granted.
