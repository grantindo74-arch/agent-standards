# Agent Standards Briefing — History, Machine Setup & Rules for Collaborating Agents

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> below waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3).

> **Written By**: Antigravity (on Windows Desktop `Bpackclover`)  
> **Date**: 2026-12-08  
> **Intended Audience**: Claude (Claude Code / Claude.ai) and any future AI coding agent working on these standards  
> **Master Repo**: `https://github.com/grantindo74-arch/agent-standards` (Public since 2026-12-08) — Local clone: `C:\Users\user\code\agent-standards`

---

## 1. Mission & Context (Why This Document Exists)

The builder is a non-technical creator building personal, family, and public brand projects across three machines — **Windows Desktop (`Bpackclover`)**, **Laptop**, and an always-on **DigitalOcean Linux VM** — while switching between **Antigravity** and **Claude** (and potentially future AI coding tools).

The mission is to maintain **one portable, agent-agnostic set of global workflow standards** that works cleanly across every AI tool and every machine without tools overwriting each other or drifting out of sync. Because the builder is temporarily moving the standards-refinement work over to **Claude**, this briefing captures the exact discussions, decisions, and machine setup done in **Antigravity** so Claude can pick up seamlessly without stepping on Antigravity's toes.

---

## 2. Timeline & Decisions Made So Far

### 2026-12-06 — Standardizing `GLOBAL.md` into Global Rules v2 *(in Antigravity)*
In a session in one of the builder's private project repos, the builder shared an earlier Claude-focused `GLOBAL.md` and asked how to standardize it across tools and machines. We preserved all of the builder's core habits (plain-language teaching, direct/honest feedback with no glazing, `known vs. assumed` & `tested vs. untested`, dated decisions in files, and `Always Ask Me First` guardrails) and resolved **3 tool-specific tensions**:

1. **Tool-Specific Naming (`CLAUDE.md` vs. `AGENTS.md`)**:
   - *Before*: The old `GLOBAL.md` pointed to `CLAUDE.md` per project and a Google Drive `"Claude"` folder. That works in Claude Code, whereas Antigravity, Codex, and Cursor auto-load `AGENTS.md`.
   - *Decision*: Standardize on **`AGENTS.md`** as the universal single source of truth in every project repo, paired with a lightweight 2-line **`CLAUDE.md` pointer** (`Read AGENTS.md first`) for Claude Code, plus a matching tool-agnostic Google Drive project folder.
2. **One `setup.md` vs. Blueprint + Session State (`DESIGN-PLAN.md` + `HANDOFF.md`)**:
   - *Before*: The old `GLOBAL.md` combined planning and session state into a single `setup.md`.
   - *Decision*: Split them into **`DESIGN-PLAN.md`** (permanent blueprint: goal, steps, tools/costs, risks, and pass/fail tests written *before* testing) and **`HANDOFF.md`** (short-term session-to-session state so any chat or AI tool can pick up where the last one left off).
3. **Two GitHub Accounts (`grantindo74-arch` vs. `grantbuildswithai-creator`)**:
   - *Before*: The old `GLOBAL.md` listed only `grantindo74-arch`.
   - *Decision*: Document both accounts explicitly so no agent pushes a personal project to the public brand account (or vice versa):
     - **`grantindo74-arch`** — Personal & private projects *(also the current default for Claude Code)*.
     - **`grantbuildswithai-creator`** — Public & brand projects.

We installed Global Rules v2 on `Bpackclover` at both `C:\Users\user\.gemini\config\AGENTS.md` (Antigravity) and `C:\Users\user\.claude\CLAUDE.md` (Claude Code).

### 2026-12-07 — Rollout Across Active Local Repos
Using those global rules, the builder audited and standardized several private local project repos with `AGENTS.md`, `CLAUDE.md` pointers, `DESIGN-PLAN.md`, and `HANDOFF.md`.

### 2026-12-08 — Centralizing into `grantindo74-arch/agent-standards`
To stop maintaining duplicate copies by hand, we created the `agent-standards` repo (`d6fa915`; private at first, made public later the same day) at `C:\Users\user\code\agent-standards`:
- Added two updates to `AGENTS.md`: a top sync header pointing to `grantindo74-arch/agent-standards`, and a Windows PowerShell tip (`use npm.cmd instead of npm when ExecutionPolicy blocks npm.ps1`).
- Created **`sync-windows.ps1`**: copies `AGENTS.md` into both `~/.gemini/config/AGENTS.md` and `~/.claude/CLAUDE.md` (avoiding Windows symlinks, which often fail without Administrator privileges or Developer Mode) and verifies identical SHA-256 hashes.
- Created **`sync-linux.sh`**: creates symlinks (`ln -sf`) by default (or copies with `--copy`) on Linux/macOS and verifies SHA-256 hashes. Configured `.gitattributes` (`*.sh text eol=lf`) so `sync-linux.sh` stays Unix-safe even when edited on Windows.
- Ran `sync-windows.ps1` on `Bpackclover` and verified all three files match byte-for-byte (SHA-256: `BD3A360762E7E6A04462BE18781FAAD165446E51163EF8413C8503BE0D3E8559`).

---

## 3. Exact Current Machine Configuration (`Bpackclover` — Windows 11 Pro)

- **Master Repo Path**: `C:\Users\user\code\agent-standards`
- **Antigravity Global Rules Path** *(auto-loaded by Antigravity)*: `C:\Users\user\.gemini\config\AGENTS.md`
- **Claude Code Global Rules Path**: `C:\Users\user\.claude\CLAUDE.md`
- **Git Identity & Auth Nuances** *(important so you don't commit or push under the wrong account)*:
  - Global `C:\Users\user\.gitconfig` currently has `user.name=grantbuildswithai-creator`, a personal email address, and delegates GitHub credentials to `gh auth git-credential`.
  - Inside `C:\Users\user\code\agent-standards\.git\config`, **repo-local** Git identity is set to `user.name=grantindo74-arch` and, since 2026-12-13, that account's **GitHub noreply** email address (this repo is public, so commits must never carry a personal email).
  - Both `grantbuildswithai-creator` and `grantindo74-arch` are authenticated in `gh` CLI on this PC (`gh auth status`). **Always run `gh auth switch --user grantindo74-arch` before pushing `agent-standards`**, and switch back to `grantbuildswithai-creator` when working on public/brand repos.

---

## 4. Non-Negotiable Rules to Avoid Stepping on Each Other's Toes

1. **Single Source of Truth (`AGENTS.md` only):** Never edit `C:\Users\user\.claude\CLAUDE.md` or `C:\Users\user\.gemini\config\AGENTS.md` directly. Always edit `C:\Users\user\code\agent-standards\AGENTS.md`, run `powershell -ExecutionPolicy Bypass -File C:\Users\user\code\agent-standards\sync-windows.ps1` (or `./sync-linux.sh` on Linux/VM), and then commit and push.
2. **Stay Agent-Agnostic:** Keep global workflow rules tool-neutral (`AGENTS.md` primary + lightweight `CLAUDE.md` pointer per project; avoid tool-specific folder or brand names in core workflows). If a specific tool needs its own adapter (such as Claude hooks/settings or Antigravity `.agents/rules`), keep those adapters cleanly separated from the shared `AGENTS.md` core.
3. **Preserve Both Sync Targets:** Antigravity reads `~/.gemini/config/AGENTS.md` (not `~/.claude/CLAUDE.md`). Keep `sync-windows.ps1` and `sync-linux.sh` updating **both** targets whenever `AGENTS.md` changes.
4. **Record Dated Decisions & Update `HANDOFF.md`:** Whenever you update rules, templates, or sync scripts, log the dated decision in `DESIGN-PLAN.md` and update `HANDOFF.md` so Antigravity (or any other agent) can resume cleanly later.
5. **Verify GitHub Account Before Pushing:** Always check `gh auth status` before pushing so private standards stay under `grantindo74-arch` and public repos stay under `grantbuildswithai-creator`.

---

## 5. Good Next Tasks & Open Questions for Claude

- ~~**Verify Claude Code auto-loading:** Confirm Claude Code on `Bpackclover` automatically loads `C:\Users\user\.claude\CLAUDE.md` without errors.~~ **Done 2026-12-13 (Claude Code, Desktop):** the file loaded into a new session automatically.
- **Merge any missing personal rules:** Review any extra workflow notes the builder drafted in earlier Claude chats, merge approved additions into `AGENTS.md`, and re-run `sync-windows.ps1`.
- **Roll out to Laptop & DigitalOcean VM:** Clone `grantindo74-arch/agent-standards` on both machines and run `sync-windows.ps1` / `./sync-linux.sh`.
- **Fix 2-GitHub-account friction long-term:** Design a cleaner, permanent multi-account Git setup (for example, `includeIf` directory-based Git configs or SSH host aliases) so pushing to `grantindo74-arch` vs. `grantbuildswithai-creator` doesn't require manual `gh auth switch` every time.
- **Optional starter templates & shared skills:** Consider adding agent-agnostic project templates (`AGENTS.md`, `DESIGN-PLAN.md`, `HANDOFF.md`) or portable `SKILL.md` skills to `agent-standards` once the core rules stabilize.
