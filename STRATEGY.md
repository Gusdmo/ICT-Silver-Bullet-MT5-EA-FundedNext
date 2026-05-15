# STRATEGY.md — ICT Silver Bullet Strategy Source of Truth

## Status

Initial draft. This file must be refined in Phase 1 before full EA implementation.

This document is the authoritative strategy source of truth. The EA must implement this document, not unstated assumptions.

## Strategy Name

ICT Silver Bullet strategy for MT5 EA implementation.

## Timeframes

- 15-minute timeframe for bias, liquidity context, BOS/CHoCH confirmation.
- 1-minute to 3-minute timeframe for entry confirmation.

## Kill Zones

Use New York time.

- Silver Bullet 1: 10:00 AM to 11:00 AM New York time.
- Silver Bullet 2: 2:00 PM to 3:00 PM New York time.

EA must trade only inside configured kill zones.

## Assets

Initial configurable asset universe:

- EURUSD
- GBPUSD
- XAUUSD
- NAS100 / US30

Assets must be configurable because broker symbol names vary.

## Core Logic

1. Pre-session: mark daily / 4H bias. Higher highs and higher lows imply bullish bias. Lower highs and lower lows imply bearish bias.
2. Mark buy-side liquidity above recent swing highs.
3. Mark sell-side liquidity below recent swing lows.
4. Wait for liquidity sweep where price takes out a liquidity pool with a strong displacement candle.
5. Confirm BOS or CHoCH on the 15-minute timeframe.
6. Identify Fair Value Gap using a 3-candle imbalance created by displacement.
7. Wait for retrace to the FVG plus 61.8% to 78.6% Fibonacci retracement of the displacement leg.
8. Treat order block confluence as a configurable confirmation filter.
9. Entry: limit or market entry on 1-minute to 3-minute confirmation candle, such as engulfing or rejection.
10. Stop-loss: beyond swept liquidity or order block, while enforcing maximum configured account risk.
11. Targets: next liquidity pool or minimum configured R:R. Initial target default should be at least 1:3 where feasible.
12. Partial close at 1:1 if enabled.
13. Trail remainder with market structure if enabled.
14. No trade outside kill zones.
15. No trade if daily drawdown protection has triggered.
16. Maximum 1 to 3 trades per day, configurable.
17. No revenge trading.
18. No martingale.
19. No grid recovery.
20. No reckless averaging down.
21. No prohibited HFT behavior.
22. No news trading when the news filter is enabled.

## Draft Implementation Interpretation

The following subsections are not final locked definitions. They are implementation targets to refine in Phase 1.

### Bias

Bias is initially described as:

- bullish when higher highs and higher lows are present,
- bearish when lower highs and lower lows are present,
- neutral when structure is mixed or insufficient.

TODO: Define exact lookback length, swing algorithm, and whether daily or 4H bias has priority.

### Liquidity Pools

Buy-side liquidity:

- price area above recent swing highs.

Sell-side liquidity:

- price area below recent swing lows.

TODO: Define how many swings are considered, the minimum swing separation, and whether equal highs/equal lows count.

### Liquidity Sweep

A liquidity sweep occurs when price takes out a defined buy-side or sell-side liquidity pool and then shows a strong displacement response.

TODO: Define whether sweep requires candle close beyond the level, wick-only breach, minimum pip/point breach, or return back inside the range.

### Displacement Candle

A displacement candle is a strong directional candle after the sweep.

TODO: Define threshold using ATR multiple, body-to-range ratio, candle size relative to recent average, or a combination.

### BOS / CHoCH

BOS or CHoCH must be confirmed on the 15-minute timeframe.

TODO: Define exact structure break rules, whether close is required beyond structure, and whether wick breaks count.

### Fair Value Gap

Initial FVG definition:

- A 3-candle imbalance created by displacement.

TODO: Define bullish and bearish FVG mathematically using candle high/low relationships.

### Fibonacci Retracement

The desired retracement zone is 61.8% to 78.6% of the displacement leg.

TODO: Define exact displacement leg anchor points.

### Order Block Confluence

Order block confluence is configurable.

TODO: Define order block candle selection and invalidation.

### Entry Confirmation

Entry timeframe:

- 1-minute to 3-minute confirmation candle.

Entry confirmation examples:

- engulfing candle,
- rejection candle.

TODO: Define exact engulfing and rejection candle rules.

### Stop-Loss

Stop-loss should be beyond swept liquidity or order block while enforcing maximum configured account risk.

TODO: Define precedence when swept liquidity and order block imply different stop-loss locations.

### Targets

Default targets:

- next liquidity pool, or
- minimum configured R:R, initially at least 1:3 where feasible.

TODO: Define target selection hierarchy.

### Partial Close

Partial close at 1:1 if enabled.

TODO: Define partial percent and whether stop moves to break-even after partial.

### Trailing Stop

Trail remainder with market structure if enabled.

TODO: Define trailing structure event and update frequency.

### No-Trade Conditions

No trade if:

- outside enabled kill zones,
- daily drawdown protection has triggered,
- max total loss protection has triggered,
- max trades per day reached,
- spread exceeds configured maximum,
- slippage risk exceeds configured maximum,
- compliance rules are required but unverified,
- news filter blocks trading,
- holiday filter blocks trading,
- market data is insufficient,
- required timeframe data is unavailable,
- duplicate position or duplicate setup is detected.

## Prohibited Behavior

The EA must not implement:

- martingale,
- grid recovery,
- reckless averaging down,
- prohibited HFT behavior,
- latency arbitrage,
- intentional prop-firm rule circumvention,
- news trading when news filter is enabled.

## Phase 1 Lockdown Checklist

Phase 1 must resolve or explicitly defer these items:

- [ ] Exact swing-high and swing-low detection.
- [ ] Liquidity-pool lookback and clustering logic.
- [ ] Sweep breach and confirmation rules.
- [ ] Displacement threshold.
- [ ] BOS rules.
- [ ] CHoCH rules.
- [ ] Bullish FVG formula.
- [ ] Bearish FVG formula.
- [ ] FVG validity and mitigation rules.
- [ ] Fibonacci leg anchor rules.
- [ ] Order block definition and invalidation.
- [ ] Entry confirmation candle rules.
- [ ] Stop-loss selection hierarchy.
- [ ] Target selection hierarchy.
- [ ] Partial close percentage.
- [ ] Break-even behavior.
- [ ] Structure trailing behavior.
- [ ] Multi-symbol scan model.
- [ ] Holiday/news filter data source.
- [ ] Fail-closed behavior when data is unavailable.

## Live-Trading Approval Status

No live-trading approval has been granted.
