# agent-standards

> **⚠️ PLANNING STAGE (owner decision, 2026-12-08). Not live yet.** This repo is where agent-agnostic workflow
> standards (`AGENTS.md`, `SKILL.md` skills) are being planned by several AI agents. **Do not run
> `sync-windows.ps1` or `sync-linux.sh`**: on most machines they would overwrite the live global rules, which
> still come from a separate repo. The sync steps below are **on hold until v1**.
>
> **Start here:** `HANDOFF.md` (current state and next steps), then `DESIGN-PLAN.md` (decisions and roadmap).
> Ideas go in `INBOX.md`; skill ideas in `skills/IDEAS.md`. This repo is **public**: keep everything impersonal.

Personal global workflow rules (`AGENTS.md`) and sync scripts so **Antigravity** and **Claude Code** follow the same instructions across Windows Desktop, Laptop, and the DigitalOcean Linux VM.

## How It Will Work at v1 *(on hold — do not run yet)*
1. **`AGENTS.md` in this repo is the single source of truth.** Always edit this file — never edit the installed copies in `~/.gemini/config/` or `~/.claude/` directly, or your changes will be overwritten next time you sync.
2. Run the sync script for your operating system to update both AI tools on that machine:
   - **Windows (PowerShell):**
     ```powershell
     powershell -ExecutionPolicy Bypass -File .\sync-windows.ps1
     ```
   - **Linux / DigitalOcean VM / macOS (Bash):**
     ```bash
     chmod +x ./sync-linux.sh
     ./sync-linux.sh
     ```
     *(Pass `--copy` to copy instead of symlinking.)*
3. Commit and push your change to `grantindo74-arch/agent-standards`.
4. On any other machine, pull the latest changes (`git pull`) and re-run that machine's sync script.

## Target Paths Updated by Sync
- **Antigravity:** `~/.gemini/config/AGENTS.md` (`%USERPROFILE%\.gemini\config\AGENTS.md` on Windows)
- **Claude Code:** `~/.claude/CLAUDE.md` (`%USERPROFILE%\.claude\CLAUDE.md` on Windows)
