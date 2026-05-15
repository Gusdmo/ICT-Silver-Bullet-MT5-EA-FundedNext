# Codex Prompt — Phase 2 EA Architecture Skeleton

Use this after Phase 1 strategy lockdown is committed or after the user explicitly approves proceeding with documented TODOs.

```text
You are continuing the ICT Silver Bullet MT5 EA project.

Start by following AGENTS.md exactly:
1. Confirm the working directory.
2. Run git status --short.
3. Read AGENTS.md, README.md, PROJECT_PLAN.md, STRATEGY.md, CONFIG.ini, docs/FUNDEDNEXT_RULES.md, and any source files under src/.
4. Identify the current phase as Phase 2 — EA Architecture Skeleton.

Task:
Create the initial MQL5 EA architecture skeleton in:

src/SilverBulletEA.mq5

Requirements:
1. Use modern MQL5 compatible with MT5 build 4000+.
2. Include:
   - #property metadata,
   - clear input parameters matching CONFIG.ini,
   - OnInit,
   - OnDeinit,
   - OnTick,
   - OnTimer.
3. Add fail-closed configuration validation.
4. Add placeholders/stubs for:
   - logging,
   - session handling,
   - risk gate,
   - compliance gate,
   - market structure engine,
   - ICT setup engine,
   - execution engine,
   - trade management engine.
5. Do not implement real trade execution yet unless Phase 5 risk gates and Phase 8 execution requirements are explicitly reached.
6. Ensure any future order-placement path is blocked by default.
7. Preserve strategy behavior from STRATEGY.md and do not introduce unstated rules.
8. Update README.md compile placeholder only if useful.
9. Do not approve live trading.

After changes:
1. Provide full file contents for src/SilverBulletEA.mq5 and any changed docs.
2. Provide exact compile instructions for MetaEditor.
3. Run or request compile validation depending on environment availability.
4. Run git status --short.
5. Provide the exact commit command:
   git add src/SilverBulletEA.mq5 README.md
   git commit -m "feat: add initial EA architecture skeleton"
6. Provide current phase completion percentage and overall project completion percentage.
7. State explicitly that no live-trading approval has been granted.
```
