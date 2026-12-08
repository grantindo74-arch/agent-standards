# `agent-standards` — Session Handoff

## Last Updated
- **Date**: 2026-12-08
- **Tool**: Antigravity

## Current State
- **Repo Created**: Private GitHub repo `grantindo74-arch/agent-standards`, cloned locally on Desktop (`Bpackclover`) at `C:\Users\user\code\agent-standards`.
- **Agent Briefing Added (`2026-12-08`)**: Created `AGENT-BRIEFING.md` documenting the full history, machine paths, Git/GitHub account setup, and collaboration rules so **Claude** can continue evolving these agent-agnostic standards without colliding with Antigravity.
- **Synced Machines**:
  - [x] **Windows Desktop (`Bpackclover`)** — Initialized and synced via `sync-windows.ps1` (`2026-12-08`).
  - [ ] **Laptop** — Not cloned/synced yet.
  - [ ] **DigitalOcean Linux VM** — Not cloned/synced yet.

## Exact Next Steps (For Claude & Other Machines)
1. **If continuing standards work in Claude**: Read `AGENT-BRIEFING.md` and `AGENTS.md` first, verify Claude Code auto-loads `~/.claude/CLAUDE.md`, and always sync via `sync-windows.ps1` / `sync-linux.sh` after editing `AGENTS.md`.
2. **On Laptop**:
   - Clone with `gh auth switch --user grantindo74-arch` then `gh repo clone grantindo74-arch/agent-standards`.
   - Run `.\sync-windows.ps1` (or `./sync-linux.sh` if macOS/Linux).
3. **On DigitalOcean Linux VM**:
   - Clone `grantindo74-arch/agent-standards`.
   - Run `chmod +x sync-linux.sh; ./sync-linux.sh`.
4. **Whenever updating rules**:
   - Edit `AGENTS.md` inside `agent-standards`, run the local sync script, commit, and push; then `git pull` + re-run the sync script on other machines.
