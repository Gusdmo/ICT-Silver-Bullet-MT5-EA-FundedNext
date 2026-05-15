# Codex Initial Prompt — Phase 0 Repository Bootstrap

Use this prompt in a fresh Codex session if you want Codex to create the project locally from scratch.

```text
You are now starting a fresh Codex session for the ICT Silver Bullet MT5 EA project.

Project root:
E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext

GitHub repo:
The repo does not exist yet. Ask me for my GitHub username and desired repo name before giving push commands.

IMPORTANT SESSION RULES

1. This is a fresh Codex session. Do not rely on memory from prior sessions.
2. All project memory, state, strategy rules, configuration, documentation, code, logs, backtest results, and handoff notes must live only in versioned files inside the project root.
3. Do not keep strategy details only in conversation. Persist them in files.
4. Do not write MQL5 source code in this first step. This first step is only for local project setup, git initialization, folder structure, and core documentation files.
5. Do not claim FundedNext compliance from memory. FundedNext rules can vary by account model and date. Store the current intended compliance assumptions in docs/FUNDEDNEXT_RULES.md and mark anything requiring user verification.
6. Treat 0.5% risk per trade as this project's default safety cap, not necessarily as a universal FundedNext rule.
7. Do not approve or imply approval for live trading.
8. Use full file contents when creating files.
9. Provide exact PowerShell and Git commands for me to run locally.
10. Do not push directly. Give me the push commands to run.

FIRST TASK: LOCAL PROJECT BOOTSTRAP ONLY

Guide me through the exact local setup:

1. Create the directory if it does not exist:

   E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext

2. Initialize git if it is not already initialized.

3. Create the folder structure:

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
   │   └── FUNDEDNEXT_RULES.md
   ├── backtests/
   ├── logs/
   └── handoff/

4. Create and populate these files with full content:

   - AGENTS.md
   - README.md
   - PROJECT_PLAN.md
   - STRATEGY.md
   - CONFIG.ini
   - docs/FUNDEDNEXT_RULES.md
   - .gitignore

5. Do not create src/SilverBulletEA.mq5 yet. That will be done in the next phase after the docs and configuration are committed.

AFTER FILE CREATION

After creating the directory structure and files:

1. Run:

   git status --short

2. Show me the created files.

3. Provide exact commands to commit locally using a conventional commit message.

4. Ask me for my GitHub username and desired repo name before giving the remote-add and push commands.

5. Do not proceed to MQL5 EA source creation until I confirm the docs/bootstrap commit is complete.

Begin now by creating the local project structure and the documentation/bootstrap files only.
```
