# Codex Prompt — Phase 1 Strategy Specification Lockdown

Use this after Phase 0 is committed.

```text
You are continuing the ICT Silver Bullet MT5 EA project.

Start by following AGENTS.md exactly:
1. Confirm the working directory.
2. Run git status --short.
3. Read AGENTS.md, README.md, PROJECT_PLAN.md, STRATEGY.md, CONFIG.ini, and docs/FUNDEDNEXT_RULES.md.
4. Identify the current phase as Phase 1 — Strategy Specification Lockdown.

Do not write MQL5 source code in this phase.

Task:
Refine STRATEGY.md into a precise machine-implementable strategy specification suitable for later MQL5 implementation.

Requirements:
1. Preserve the current strategic intent.
2. Do not silently invent rules where ambiguity exists.
3. For every ambiguous concept, either:
   - propose a concrete default rule and mark it as pending user approval, or
   - leave it as a TODO with a precise question.
4. Define or propose definitions for:
   - swing high / swing low,
   - buy-side and sell-side liquidity,
   - liquidity sweep,
   - displacement candle,
   - BOS,
   - CHoCH,
   - bullish and bearish FVG,
   - FVG validity and mitigation,
   - Fibonacci displacement leg anchors,
   - order block confluence,
   - engulfing confirmation,
   - rejection confirmation,
   - stop-loss placement,
   - target selection,
   - partial close,
   - break-even behavior,
   - structure trailing,
   - setup invalidation,
   - no-trade conditions,
   - multi-symbol behavior.
5. Update CONFIG.ini only if new configurable parameters are required by the refined spec.
6. Update PROJECT_PLAN.md only if phase definitions need adjustment.
7. Do not approve live trading.

After changes:
1. Run git diff -- STRATEGY.md CONFIG.ini PROJECT_PLAN.md.
2. Run git status --short.
3. Provide full updated file contents for changed files.
4. Provide the exact commit command:
   git add STRATEGY.md CONFIG.ini PROJECT_PLAN.md
   git commit -m "docs: refine Silver Bullet strategy specification"
5. Provide current phase completion percentage and overall project completion percentage.
6. State explicitly that no live-trading approval has been granted.
```
