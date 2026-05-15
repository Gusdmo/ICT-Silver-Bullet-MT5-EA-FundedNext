# Research Notes

Research date: 2026-05-15

These notes capture public-source guidance used to shape the initial repository package.

## Codex Project Instructions

OpenAI Codex documentation describes `AGENTS.md` as the project-level file Codex reads before doing work. The package therefore makes `AGENTS.md` the durable operating-instructions file for future Codex sessions.

Useful source:

```text
https://developers.openai.com/codex/guides/agents-md
```

OpenAI Codex best-practices guidance recommends making repeated guidance reusable with `AGENTS.md`; the package therefore avoids relying on long repeated chat prompts for persistent repo behavior.

Useful source:

```text
https://developers.openai.com/codex/learn/best-practices
```

## MQL5 Event Model

The future EA architecture is planned around standard MQL5 event handlers.

Relevant MQL5 documentation:

```text
https://www.mql5.com/en/docs/event_handlers/oninit
https://www.mql5.com/en/docs/event_handlers/ondeinit
https://www.mql5.com/en/docs/event_handlers/ontick
https://www.mql5.com/en/docs/event_handlers/ontimer
```

Key implications for this project:

- `OnInit` should initialize and validate configuration.
- `OnDeinit` should clean up resources and timers.
- `OnTick` should handle new quote events.
- `OnTimer` should support session/time/calendar checks that should not depend only on tick arrival.

## FundedNext Rule Handling

FundedNext documentation and help-center pages show that daily loss and maximum loss rules are account-model-specific and must be verified against the selected account model and current official terms.

Useful sources:

```text
https://fundednext.com/cfd-challenge-terms
https://help.fundednext.com/en/articles/9941519-daily-loss-limit-vs-maximum-loss-limit
https://help.fundednext.com/en/articles/8019914-what-is-the-maximum-daily-loss-limit
https://help.fundednext.com/en/articles/8021132-do-i-have-to-follow-the-daily-loss-limit-maximum-loss-limit-in-the-fundednext-account
```

Key implications for this project:

- Do not hard-code one universal daily loss percentage.
- Do not claim universal FundedNext compliance without an account-model snapshot.
- Store rule assumptions in `docs/FUNDEDNEXT_RULES.md`.
- Keep the EA configurable and fail-closed when compliance settings are unverified.

## Strategy Research Boundary

The initial `STRATEGY.md` intentionally preserves the user's provided ICT Silver Bullet draft and marks implementation ambiguities as TODOs.

The project should not silently choose one internet interpretation of ICT terminology without user approval because:

- "ICT Silver Bullet" implementations vary.
- FVG, displacement, sweep, BOS, CHoCH, and order-block definitions can be implemented in multiple ways.
- Codifying the exact strategy requires Phase 1 lockdown.

## No Live-Trading Approval

This package is documentation/bootstrap only and does not approve live-money trading.
