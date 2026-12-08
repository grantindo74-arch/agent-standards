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

- **2026-12-08 — Planning stage (owner)**: This repo is the planning space for the global rules, worked on by several agents (Antigravity, Claude). It is not live yet. On the laptop (and the droplet and cloud sessions) the live setup is still the separate `claude-global` repo: each machine's `~/.claude/CLAUDE.md` holds a pointer line `@<path>/claude-global/GLOBAL.md` plus machine-only notes, refreshed hourly. Don't run the sync scripts outside the desktop until the switch-over is planned.
- **2026-12-08 — End goal (owner)**: Every device-level Claude file (`~/.claude/CLAUDE.md`) should simply **point to** this repo's `AGENTS.md`, because the standards and repos must be agent-agnostic and several agents must work in them the same way. `AGENTS.md` is the open, cross-tool standard ([agents.md](https://agents.md/)). This makes this repo's `AGENTS.md` the base text for the final rules, with anything newer from `claude-global`'s `GLOBAL.md` merged in.
- **2026-12-08 — Going public (owner, in principle)**: The owner is willing to make this repo public, because cloud sessions have no GitHub login and can only download public files (the reason `claude-global` is public). Own devices can read it while private. **Made public the same day, on the personal account, at the owner's request ("make it public now and we will clean it up later").** Still to do: remove email addresses and private repo names from the files. They remain in the git history, which stays visible unless the history is rebuilt.

### Open questions (from the 2026-12-08 grill, run in Claude Code on the laptop)
1. If public: which account owns it? The owner's rule from the same day says public projects go on the brand account, private on the personal one; `claude-global` is already a public repo on the personal account.
2. Sync design: on Claude machines, add a pointer line to `~/.claude/CLAUDE.md` (the tested `claude-global` pattern, which keeps machine notes) instead of copying over the whole file? For Antigravity, copying into `~/.gemini/config/AGENTS.md` stays (an official Antigravity global-rules location).
3. Project-level `CLAUDE.md`: the import line `@AGENTS.md` (loaded automatically by Claude Code) instead of the request "Read AGENTS.md first"?
4. Cloud sessions: confirm they fetch the rules from a public raw URL, and plan the move from `claude-global`.
5. Two-account friction: directory-based git config (`includeIf`) vs the laptop's `gh-use` helper.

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
