# `agent-standards` — Design Plan

> **Date**: 2026-12-08
> **Owner**: `grantindo74-arch` (Private)

## 1. Goal
Keep **one** single source of truth (`AGENTS.md`) for personal global AI coding agent workflow rules synced across **Windows Desktop (`Bpackclover`)**, **Laptop**, and **DigitalOcean Linux VM**, serving both **Antigravity** (`~/.gemini/config/AGENTS.md`) and **Claude Code** (`~/.claude/CLAUDE.md`) without drifting copies.

## 2. Repo Layout
- `AGENTS.md` — Single source of truth for global workflow rules (edit this file only).
- `CLAUDE.md` — Lightweight pointer (`Read AGENTS.md first`).
- `DESIGN-PLAN.md` — Architecture, decisions, risks, and pass/fail checks.
- `HANDOFF.md` — Current sync status across machines.
- `README.md` — Plain-English instructions for editing and syncing on Windows and Linux.
- `sync-windows.ps1` — Copies `AGENTS.md` to Windows Antigravity and Claude Code global rule paths and verifies SHA-256 hashes.
- `sync-linux.sh` — Links (or copies with `--copy`) `AGENTS.md` on Linux/macOS and verifies SHA-256 hashes.
- `.gitignore` & `.gitattributes` — Keep secrets out of Git and preserve Unix LF line endings for `*.sh`.

## 3. Dated Decisions
- **2026-12-08 — Copy-on-sync on Windows vs. Symlinks on Linux**:
  - On Windows, creating symlinks often fails without Administrator privileges or Developer Mode. `sync-windows.ps1` copies `AGENTS.md` into both target paths and verifies byte-for-byte SHA-256 equality.
  - On Linux/DigitalOcean VM (and macOS), `sync-linux.sh` uses `ln -sf` symlinks by default (with an optional `--copy` mode) and verifies SHA-256 hashes.
- **2026-12-08 — Private Repo under `grantindo74-arch`**: Personal workflow configuration belongs under `grantindo74-arch` as a private repo, cloned locally at `C:\Users\user\code\agent-standards` with repo-local Git author config (`grantindo74-arch`).

## 4. Tools & Costs
- Git, GitHub CLI (`gh`), PowerShell (`sync-windows.ps1`), Bash (`sync-linux.sh`) — **\$0**.

## 5. Risks & Mitigations
- **GitHub account mix-up**: Check `gh auth status` before creating or pushing (`grantindo74-arch` owns this repo, while public/brand repos use `grantbuildswithai-creator`).
- **Stale machines**: Changes pushed from one machine require running `git pull` + the local sync script on other machines.
- **Secrets exposure**: Never store API keys, tokens, passwords, or `.env` files in this repo.

## 6. What "Done" Looks Like (Pass/Fail Checks)
1. `gh repo view grantindo74-arch/agent-standards --json name,visibility,url` confirms the repo exists and `visibility` is `PRIVATE`.
2. Running `sync-windows.ps1` updates `C:\Users\user\.gemini\config\AGENTS.md` and `C:\Users\user\.claude\CLAUDE.md` with matching SHA-256 hashes against `AGENTS.md`.
3. Opening a new Antigravity chat loads the updated global rules automatically.
4. `sync-linux.sh` has LF-only line endings (`0` `\r` bytes), no secrets are present, and `git status` is clean.
