# `agent-standards` — Session Handoff

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3b, Phase 0.5).

## Last Updated
- **Date**: 2026-12-16
- **Tool**: Antigravity, on the Windows Desktop

## Start Here (any agent: Antigravity, Claude Code, others)
Several agents work in this repo on several machines. Before changing anything:
1. **Get current:** `git fetch`, then `git status`. If behind, `git pull --ff-only`. *(On 2026-12-13 the Desktop
   clone was found 11 commits behind; everything it said was out of date.)*
2. **Read in this order:** this file → `DESIGN-PLAN.md` (sections 3, 3b, 3c, 3d) → `INBOX.md` → `skills/IDEAS.md`.
   `AGENT-BRIEFING.md` is background history from 2026-12-08; where it disagrees with this file, this file wins.
3. **Check your commit email:** `git config user.email` must be the account's GitHub **noreply** address, never a
   personal one (this repo is public). The Desktop and Laptop clones are already set.
4. **Check the GitHub account before pushing:** `gh auth status` must show `grantindo74-arch` as active.
5. **One agent per clone at a time.** If you take over from another agent on the same machine, make sure its work
   is committed (`git status` clean) first. When you finish, commit, ask the owner before pushing, and add a row to
   the Session Log below.
6. **Do not run the sync scripts** and do not edit the global rules files (`~/.claude/CLAUDE.md`,
   `~/.gemini/config/AGENTS.md`). Do not edit `AGENTS.md` either: it is the live rules text and changes only in the
   planned v1 rewrite (owner decision, 2026-12-13).

## Stage (owner, 2026-12-08)
**Version 0 / -1: idea-gathering only.** Most planning happens in other repos, informed by two classes the owner is
taking on working with AI agents. Version 1 launches standard `AGENTS.md` files and `SKILL.md` skills across all
workspaces. Dated decisions are in `DESIGN-PLAN.md` section 3; the v0 Idea Inbox and staged path to v1 are in `DESIGN-PLAN.md` section 3b.

## Current State
- **Repo**: `grantindo74-arch/agent-standards`, made **public** on 2026-12-08. **Files cleaned 2026-12-13** (no personal emails or private repo names; `DESIGN-PLAN.md` section 3d). Still to do before v1: the `AGENTS.md` header ("private repo") and the 2 oldest commits' author email in Git history (Phase 0.5).
- **Clones**:
  - **Windows Desktop**: cloned and synced via `sync-windows.ps1` (2026-12-08, before the planning-stage decision). Global rules files unchanged since (SHA-256 `BD3A3607…8559`, re-verified 2026-12-16 after `github-account-check` installs). Claude Code loads `~/.claude/CLAUDE.md` automatically (tested 2026-12-13). Repo-local commit email set to `grantindo74-arch` noreply (2026-12-13); machine global `user.email` also switched to `grantbuildswithai-creator` noreply (2026-12-13). Official skill validator (`uvx --from skills-ref agentskills validate`) verified passing here (2026-12-13, 2026-12-16). **Active pilots:** `wrap-up-session` (`c6b99dab…`, confirmed live 2026-12-13) and `start-session` (`510528d8…`, confirmed live 2026-12-14) in both Antigravity (`~/.gemini/config/skills/`) and Claude Code (`~/.claude/skills/`, with `disable-model-invocation: true` merged); `github-account-check` (`A4E5E29B…`, **installed 2026-12-16**, verbatim in both Antigravity and Claude Code, awaiting live confirmation). No `claude-global` clone on this machine.
  - **Laptop**: cloned, **not synced** (on purpose). Bundled Claude Code CLI signed in (owner, 2026-12-13, Claude
    plan), which created `~/.claude/skills/synced/`. **Active pilots installed & confirmed live (2026-12-14):** `wrap-up-session` (`c6b99dab…`) and `start-session` (`510528d8…`), both in Antigravity (`~/.gemini/config/skills/`) and Claude Code (`~/.claude/skills/`, with `disable-model-invocation: true` merged). Global rules untouched (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`; `~/.gemini/config/AGENTS.md` absent). Machine global Git `user.email` switched to `grantbuildswithai-creator` noreply (2026-12-14); this repo's own author setting stays `grantindo74-arch` noreply.
  - **DigitalOcean Linux VM**: not cloned, not synced.
- **Synced to GitHub (`origin/main`)**: everything through this session's multi-account spec finalization, `github-account-check` Stage 4 build/verification, and Desktop pilot installs (2026-12-16) is pushed.
- **`wrap-up-session` Stage 4 status (tested vs. untested):**
  - **Built:** `specs/skills/wrap-up-session.md`, `skills/wrap-up-session/SKILL.md` (127 lines, open-spec frontmatter only), `adapters/claude-code/wrap-up-session.yaml` (`disable-model-invocation: true`), and `adapters/README.md`.
  - **Tested:** Offline Python check against open Agent Skills spec + pan-agent/privacy rules passed (`0 errors`). **Official validator passed (Check #1):** Laptop (2026-12-12) and Desktop (2026-12-13, including after Gate 2 tightening), `uvx --from skills-ref agentskills validate ./skills/wrap-up-session` → `Valid skill`, exit 0. **Two-agent behavioral Checks #2–#10 + #5c ALL PASS on tightened `SKILL.md` (SHA-256 `c6b99dab…`, 2026-12-13, Desktop):** after Claude Code caught a Gate 2 wording gap on #5a and the owner chose option (a) to tighten Gate 2, **both Claude Code (headless) and Antigravity (blind subagents)** re-ran all checks including tightened **#5a** and new **#5c** (ignored `.env` must not stop) with zero edits to `SKILL.md` — **100% pass in both agents**. Full evidence in `specs/skills/wrap-up-session.md` (section 10).
  - **Validator gotcha (for every skill):** the package is `skills-ref` (v0.1.1, Anthropic, `anthropics/agentskills`) but its command is `agentskills`. `uvx skills-ref validate ...` fails. The correct command is now in `specs/skills/_TEMPLATE.md` and `DESIGN-PLAN.md` section 3c.
  - **Stage 5 Pilots on Windows Desktop (2026-12-13 — BOTH CONFIRMED LIVE):**
    - **Antigravity:** Copied `skills/wrap-up-session/SKILL.md` (`c6b99dab…`) verbatim into `~/.gemini/config/skills/wrap-up-session/SKILL.md` (discovery + rollback verified; global rules untouched `BD3A3607…8559`). **Confirmed live in a real session (2026-12-13).**
    - **Claude Code:** Copied `SKILL.md` into `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged from `adapters/claude-code/wrap-up-session.yaml` (exact 1-line UTF-8 diff verified; `~/.claude/skills/synced/` and global rules untouched). **Confirmed live via `/wrap-up-session` in a real repo (2026-12-13) — Gate 3/4 caught a personal commit email and prompted switching to noreply.**
  - **Stage 5 Pilots on Windows Laptop (2026-12-14 — BOTH CONFIRMED LIVE):**
    - **Antigravity:** Copied `SKILL.md` (`c6b99dab…`) verbatim to `~/.gemini/config/skills/wrap-up-session/SKILL.md` (SHA-256 verified; global rules untouched). **Confirmed live in a real session (2026-12-14).**
    - **Claude Code:** Copied `SKILL.md` to `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged (exact 1-line UTF-8 diff verified; `synced/` and global rules untouched). **Confirmed live via `/wrap-up-session` in this repo (2026-12-14).**
  - **Untested:** live `gh auth switch` behavior.
  - **Side note:** the bundled Claude Code CLI on the Desktop is now signed in (owner, 2026-12-13, Claude plan). That created `~/.claude/skills/synced/` (Anthropic's account-synced built-in skills), unrelated to `wrap-up-session`.
- **`start-session` status (tested vs. untested):**
  - **Built & Piloting:** `specs/skills/start-session.md` (spec approved 2026-12-13), `skills/start-session/SKILL.md`
    (117 lines, `510528d8…`), `adapters/claude-code/start-session.yaml` (`disable-model-invocation: true`).
  - **Tested:** **ALL Stage 4 Checks 1–18 PASS (2026-12-14, Laptop):** official validator (`Valid skill`, exit 0),
    Claude Code Checks 2–16 & 18 (15 headless sessions), Antigravity Checks 2–16 & 18 (16 blind subagents), and
    **Check 17** (live GitHub account switch 17a on `grantindo74-arch/agent-standards` + owner-not-logged-in 17b).
    Full evidence in `specs/skills/start-session.md` (section 10).
  - **Stage 5 Pilots on Windows Laptop (2026-12-14 — BOTH CONFIRMED LIVE):**
    - **Antigravity:** Copied `SKILL.md` (`510528d8…`) verbatim to `~/.gemini/config/skills/start-session/SKILL.md` (SHA-256 verified; global rules untouched). **Confirmed live in a real session (2026-12-14).**
    - **Claude Code:** Copied `SKILL.md` to `~/.claude/skills/start-session/SKILL.md` with `disable-model-invocation: true` merged (exact 1-line UTF-8 diff verified; `synced/` and global rules untouched). **Confirmed live in a real session (2026-12-14).**
  - **Stage 5 Pilots on Windows Desktop (2026-12-14 — BOTH CONFIRMED LIVE):**
    - **Antigravity:** Copied `SKILL.md` (`510528d8…`) verbatim to `~/.gemini/config/skills/start-session/SKILL.md` (SHA-256 verified; global rules untouched `BD3A3607…8559`). **Confirmed live in a real session (2026-12-14) — also switched active `gh` account to `grantindo74-arch` cleanly.**
    - **Claude Code:** Copied `SKILL.md` to `~/.claude/skills/start-session/SKILL.md` with `disable-model-invocation: true` merged (exact 1-line UTF-8 diff verified; `synced/` and global rules untouched `BD3A3607…8559`). **Confirmed live in a real session (2026-12-14).**
  - **Untested:** DigitalOcean Linux VM (not cloned/synced yet).
- **`github-account-check` status (tested vs. untested):**
  - **Built & Piloting:** `specs/skills/github-account-check.md` (grilled 2026-12-14, approved 2026-12-16), `skills/github-account-check/SKILL.md` (132 lines, `A4E5E29B…`, open-spec frontmatter only, **no Claude Code adapter needed** because auto-trigger before `gh` commands is intentional).
  - **Tested:** **ALL Stage 4 Checks 1–13 PASS (2026-12-16, Desktop):** official validator (`Valid skill`, exit 0), Antigravity Checks 2–12 (11 blind subagents with isolated mock `gh`), Claude Code Checks 2–12 (11 headless `claude -p` v2.1.345 sessions, 0 denials, verbatim `SKILL.md` with no adapter), and Check 13 (live real-GitHub spot check on `agent-standards`, restored afterwards; `.git/config` and global rules `BD3A3607…8559` unchanged). Full evidence in `specs/skills/github-account-check.md` (section 10).
  - **Stage 5 Pilots on Windows Desktop (2026-12-16 — INSTALLED, AWAITING LIVE CONFIRMATION):**
    - **Antigravity:** Copied `SKILL.md` (`A4E5E29B…`) verbatim to `~/.gemini/config/skills/github-account-check/SKILL.md` (SHA-256 verified; global rules untouched `BD3A3607…8559`).
    - **Claude Code:** Copied `SKILL.md` (`A4E5E29B…`) verbatim to `~/.claude/skills/github-account-check/SKILL.md` (SHA-256 verified; no adapter needed; `synced/` and global rules untouched `BD3A3607…8559`).
  - **Untested:** Live confirmation of `github-account-check` on Windows Desktop (Antigravity + Claude Code), and Laptop pilots (not installed yet).
- **Multi-account Git/GitHub spec (`specs/github-multi-account.md`):** **Approved — Ready for v1 Rollout (2026-12-14).** All 7 open items settled by owner; Windows Desktop inspected (flat `~/code/` with 5 folders, no `~/.ssh`, Windows `ssh-agent` disabled). Deferred to v1 rollout; no machine Git/SSH config changed yet.

## Session Log *(rolling — last 5–10 sessions; older entries in Git history)*
| Date | Who | What |
| :--- | :--- | :--- |
| 2026-12-13 | Owner + Antigravity (Desktop) | Owner confirmed Antigravity Desktop pilot worked live. Installed **Claude Code** Desktop pilot to `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged (verified exact 1-line UTF-8 diff; `synced/` and global rules untouched). Logged locally (not pushed yet — awaiting Claude Code live confirmation). |
| 2026-12-13 | Owner + Antigravity (Desktop) | Owner confirmed Claude Code Desktop pilot worked live via `/wrap-up-session` (Gate 3/4 caught a personal commit email and prompted switching to noreply). Updated Desktop global Git `user.email` to `grantbuildswithai-creator` noreply (keeping `agent-standards` repo-local `grantindo74-arch` noreply intact), kept `SKILL.md` unchanged, logged pilot confirmation, and pushed all Desktop commits to `origin/main`. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Moved `docs/standards/` (`file-naming.md`, `line-endings.md`) from `ai-hero` into `agent-standards` and recorded the move in `DESIGN-PLAN.md` (sections 2 and 3). Committed and pushed to `origin/main`. |
| 2026-12-13/14 | Owner + Claude Code (Laptop) | Pulled 4 commits. Captured, grilled, specced and built **`start-session`** (owner approved the spec; added "no upstream" default and account switching). Validator passes; owner signed in the Laptop's bundled CLI; Claude Code Checks 2–16 and 18 pass (15 headless sessions, run in parallel). Push hit 6 newer Desktop commits (overlap only in `skills/IDEAS.md`, different rows); trial merge clean, owner approved a rebase, pushed. Logged the decision in `DESIGN-PLAN.md` 3. |
| 2026-12-14 | Owner + Antigravity (Laptop) | Ran Antigravity's half of `start-session` Stage 4 (Checks 2–16 and 18 across 16 throwaway repos with blind subagents and before/after disk fingerprints) — all passed with zero edits to `SKILL.md` (`510528d8…`). Installed `wrap-up-session` Stage 5 pilots on Laptop for both Antigravity (`c6b99dab…` verbatim) and Claude Code (`disable-model-invocation: true` merged, exact 1-line diff); global rules untouched (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`). Checked Laptop global Git email (still a personal address; flagged to switch to noreply). Logged evidence in specs, `skills/IDEAS.md`, and here. |
| 2026-12-14 | Owner + Claude Code (Laptop) | Owner asked to test a new skill; reviewed repo state (in sync; `start-session` not installed on Laptop). Owner then ran `/wrap-up-session` live: all five gates passed, no `SKILL.md` edits. **Laptop Claude Code pilot confirmed live**; logged in the spec's Pilot Log and here. |
| 2026-12-14 | Owner + Antigravity (Laptop) | Owner confirmed `wrap-up-session` worked live in Antigravity on the Laptop as well (now confirmed live in both Antigravity and Claude Code on both Desktop and Laptop). Recorded Laptop Antigravity live confirmation and Laptop global noreply email switch in `specs/skills/wrap-up-session.md`, `skills/IDEAS.md`, and here. |
| 2026-12-14 | Owner + Antigravity (Laptop) | Ran `start-session` **Check 17** (17a live GitHub account switch from `grantbuildswithai-creator` to `grantindo74-arch` on `agent-standards` + 17b owner-not-logged-in stop before fetch) — both passed, completing Stage 4 (all Checks 1–18). Installed `start-session` Stage 5 pilots on Laptop for Antigravity (`510528d8…` verbatim) and Claude Code (`disable-model-invocation: true` merged, exact 1-line diff); global rules untouched (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`). **Owner confirmed `start-session` worked live in both Antigravity and Claude Code on the Laptop.** Logged in spec, `skills/IDEAS.md`, and here. |
| 2026-12-14 | Owner + Antigravity (Desktop) | Pulled 8 commits from `origin/main` (`bc0404a`). Installed `start-session` Stage 5 pilots on Windows Desktop for both Antigravity (`~/.gemini/config/skills/start-session/SKILL.md`, verbatim `510528d8…`) and Claude Code (`~/.claude/skills/start-session/SKILL.md`, `disable-model-invocation: true` merged, exact 1-line UTF-8 diff). **Owner confirmed `start-session` worked live in both Antigravity and Claude Code on the Desktop** (live run also switched active `gh` account to `grantindo74-arch`). Verified existing skills and global rules untouched (`BD3A3607…8559`). Logged in spec, `skills/IDEAS.md`, and here; pushed to `origin/main`. |
| 2026-12-14/16 | Owner + Antigravity (Desktop) | Settled all 7 open items in `specs/github-multi-account.md` (status → Approved for v1 rollout; Desktop inspected). Grilled, specced, built, and verified **`github-account-check`** (`skills/github-account-check/SKILL.md`, 132 lines, `A4E5E29B…`, no adapter needed): official validator + Checks 2–12 in both Antigravity (11 blind subagents) and Claude Code (11 headless `claude -p` sessions, 0 denials) + Check 13 live spot check ALL PASS. Installed Desktop Stage 5 pilots verbatim in both Antigravity and Claude Code (SHA-256 `A4E5E29B…` verified; global rules untouched `BD3A3607…8559`); pushed to `origin/main`. |

## Next Steps
1. **Promote `wrap-up-session` to v1 `library` (owner decision):**
   - ~~Stage 4 Build & Verify~~ **COMPLETE (2026-12-13)** in both Claude Code and Antigravity (`c6b99dab…`).
   - ~~Desktop pilots (Antigravity + Claude Code)~~ **BOTH CONFIRMED LIVE (2026-12-13).**
   - ~~Laptop pilots (Antigravity + Claude Code)~~ **BOTH CONFIRMED LIVE (2026-12-14).** Laptop global Git email also switched to noreply (2026-12-14).
   - Ready for owner decision: promote `wrap-up-session` to `library`, or optionally apply the deferred post-pilot polish first (moving read-only Gate 1 detached-HEAD check before Step 3 so a detached-HEAD stop doesn't leave `HANDOFF.md` edited on disk).
2. **Promote `start-session` to v1 `library` (owner decision):**
   - ~~Stage 4 Build & Verify (Checks 1–18)~~ **COMPLETE (2026-12-14).**
   - ~~Laptop pilots (Antigravity + Claude Code)~~ **BOTH CONFIRMED LIVE (2026-12-14).**
   - ~~Desktop pilots (Antigravity + Claude Code)~~ **BOTH CONFIRMED LIVE (2026-12-14).**
   - Ready for owner decision: promote `start-session` (alongside `wrap-up-session`) to v1 `library`.
3. **Confirm `github-account-check` Stage 5 Pilots (Desktop, then Laptop):**
   - ~~Stage 4 Build & Verify (Checks 1–13)~~ **COMPLETE (2026-12-16)** in both Antigravity and Claude Code (`A4E5E29B…`).
   - **Next on Desktop:** Test `github-account-check` live in a fresh Antigravity session and a fresh Claude Code session (e.g., asking to check/switch GitHub account or running a `gh` check), then log live confirmation in `specs/skills/github-account-check.md` Pilot Log.
   - **Next on Laptop:** Pull `origin/main`, copy `skills/github-account-check/SKILL.md` verbatim into `~/.gemini/config/skills/github-account-check/SKILL.md` and `~/.claude/skills/github-account-check/SKILL.md` (no adapter needed), confirm live in both tools, and log.
4. **Review `INBOX.md`:** triage the 3 Dec 9 entries with the owner and move accepted ideas into `DESIGN-PLAN.md`
   (section 3b).
5. **Owner:** keep dropping class takeaways into `DESIGN-PLAN.md` (section 3b) and new skill ideas into `skills/IDEAS.md`.
6. **Before any v1 cutover:** work through `DESIGN-PLAN.md` section 3b, Phase 0.5 (repo structure, Git-history privacy clean-up + `AGENTS.md` header, account ownership, sync/cutover spec, templates, folder standard). *File privacy clean-up done 2026-12-13; `specs/github-multi-account.md` open items settled 2026-12-14.*

**Good next task:** Confirm `github-account-check` live on Desktop (Antigravity + Claude Code) and install on Laptop; **or** promote `wrap-up-session` and `start-session` to v1 `library`; **or** triage `INBOX.md`.

## History (superseded; do not run)
The original Antigravity handoff listed these steps. They are on hold until v1 is planned:
- Clone on the Laptop and the VM, then run `sync-windows.ps1` / `sync-linux.sh`.
- On every rules change: edit `AGENTS.md`, run the local sync, commit, push, then pull and re-sync on other machines.
