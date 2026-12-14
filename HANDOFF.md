# `agent-standards` — Session Handoff

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3b, Phase 0.5).

## Last Updated
- **Date**: 2026-12-14
- **Tool**: Antigravity, on the Windows Laptop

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
  - **Windows Desktop**: cloned and synced via `sync-windows.ps1` (2026-12-08, before the planning-stage decision). Global rules files unchanged since (SHA-256 `BD3A3607…8559`, re-verified 2026-12-13 after both pilots). Claude Code loads `~/.claude/CLAUDE.md` automatically (tested 2026-12-13). Repo-local commit email set to `grantindo74-arch` noreply (2026-12-13); machine global `user.email` also switched to `grantbuildswithai-creator` noreply (2026-12-13). Official skill validator (`uvx --from skills-ref agentskills validate`) verified passing here (2026-12-13). **Active pilots installed & confirmed live (2026-12-13):** Antigravity (`~/.gemini/config/skills/wrap-up-session/SKILL.md`, `c6b99dab…`) and Claude Code (`~/.claude/skills/wrap-up-session/SKILL.md`, with `disable-model-invocation: true` merged). No `claude-global` clone on this machine.
  - **Laptop**: cloned, **not synced** (on purpose). Bundled Claude Code CLI signed in (owner, 2026-12-13, Claude
    plan), which created `~/.claude/skills/synced/`. **`wrap-up-session` pilots installed (2026-12-14, pending live confirmation):** Antigravity (`~/.gemini/config/skills/wrap-up-session/SKILL.md`, `c6b99dab…`) and Claude Code (`~/.claude/skills/wrap-up-session/SKILL.md`, with `disable-model-invocation: true` merged). Global rules untouched (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`; `~/.gemini/config/AGENTS.md` absent). Machine global Git `user.email` is still a personal address (flagged 2026-12-14 for owner decision to switch to the brand noreply address); this repo's own author setting is `grantindo74-arch` noreply.
  - **DigitalOcean Linux VM**: not cloned, not synced.
- **Synced to GitHub (`origin/main`)**: everything through the `start-session` test evidence (`ac04907`, 2026-12-14) is pushed; this wrap-up's `HANDOFF.md` / `DESIGN-PLAN.md` update is being committed and pushed with it.
- **`wrap-up-session` Stage 4 status (tested vs. untested):**
  - **Built:** `specs/skills/wrap-up-session.md`, `skills/wrap-up-session/SKILL.md` (127 lines, open-spec frontmatter only), `adapters/claude-code/wrap-up-session.yaml` (`disable-model-invocation: true`), and `adapters/README.md`.
  - **Tested:** Offline Python check against open Agent Skills spec + pan-agent/privacy rules passed (`0 errors`). **Official validator passed (Check #1):** Laptop (2026-12-12) and Desktop (2026-12-13, including after Gate 2 tightening), `uvx --from skills-ref agentskills validate ./skills/wrap-up-session` → `Valid skill`, exit 0. **Two-agent behavioral Checks #2–#10 + #5c ALL PASS on tightened `SKILL.md` (SHA-256 `c6b99dab…`, 2026-12-13, Desktop):** after Claude Code caught a Gate 2 wording gap on #5a and the owner chose option (a) to tighten Gate 2, **both Claude Code (headless) and Antigravity (blind subagents)** re-ran all checks including tightened **#5a** and new **#5c** (ignored `.env` must not stop) with zero edits to `SKILL.md` — **100% pass in both agents**. Full evidence in `specs/skills/wrap-up-session.md` (section 10).
  - **Validator gotcha (for every skill):** the package is `skills-ref` (v0.1.1, Anthropic, `anthropics/agentskills`) but its command is `agentskills`. `uvx skills-ref validate ...` fails. The correct command is now in `specs/skills/_TEMPLATE.md` and `DESIGN-PLAN.md` section 3c.
  - **Stage 5 Pilots on Windows Desktop (2026-12-13 — BOTH CONFIRMED LIVE):**
    - **Antigravity:** Copied `skills/wrap-up-session/SKILL.md` (`c6b99dab…`) verbatim into `~/.gemini/config/skills/wrap-up-session/SKILL.md` (discovery + rollback verified; global rules untouched `BD3A3607…8559`). **Confirmed live in a real session (2026-12-13).**
    - **Claude Code:** Copied `SKILL.md` into `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged from `adapters/claude-code/wrap-up-session.yaml` (exact 1-line UTF-8 diff verified; `~/.claude/skills/synced/` and global rules untouched). **Confirmed live via `/wrap-up-session` in a real repo (2026-12-13) — Gate 3/4 caught a personal commit email and prompted switching to noreply.**
  - **Stage 5 Pilots on Windows Laptop (2026-12-14 — INSTALLED, PENDING LIVE CONFIRMATION):**
    - **Antigravity:** Copied `SKILL.md` (`c6b99dab…`) verbatim to `~/.gemini/config/skills/wrap-up-session/SKILL.md` (SHA-256 verified; global rules untouched).
    - **Claude Code:** Copied `SKILL.md` to `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged (exact 1-line UTF-8 diff verified; `synced/` and global rules untouched).
  - **Untested:** live `gh auth switch` behavior and live session confirmation of the **Laptop** pilots.
  - **Side note:** the bundled Claude Code CLI on the Desktop is now signed in (owner, 2026-12-13, Claude plan). That created `~/.claude/skills/synced/` (Anthropic's account-synced built-in skills), unrelated to `wrap-up-session`.
- **`start-session` status (tested vs. untested):**
  - **Built (draft):** `specs/skills/start-session.md` (spec approved 2026-12-13), `skills/start-session/SKILL.md`
    (117 lines), `adapters/claude-code/start-session.yaml` (`disable-model-invocation: true`).
  - **Tested:** official validator passes (Laptop, 2026-12-13). **Claude Code Checks 2–16 and 18 all pass**
    (2026-12-14, Laptop, 15 headless sessions) and **Antigravity Checks 2–16 and 18 all pass** (2026-12-14, Laptop,
    16 blind subagents in throwaway repos, zero `SKILL.md` edits, before/after disk fingerprints clean). Full evidence in
    `specs/skills/start-session.md` (section 10).
  - **Untested:** Check 17 (live account switch against real GitHub). Status stays `spec'd` until Check 17 passes (or
    owner approves moving to `built` / Pilot with Check 17 spot-checked during Pilot).

## Session Log *(rolling — last 5–10 sessions; older entries in Git history)*
| Date | Who | What |
| :--- | :--- | :--- |
| 2026-12-13 | Owner + Antigravity (Desktop) | Verified official validator passes on Desktop (`Valid skill`), verified Antigravity user-level skills path (`~/.gemini/config/skills/<name>/SKILL.md`) in `DESIGN-PLAN.md` 3c, and ran Antigravity's half of `wrap-up-session` Checks #2–#10 verbatim in 10 isolated throwaway repos with local bare remotes — all passed (global rules SHA-256 unchanged). Recorded results in `specs/skills/wrap-up-session.md` and `skills/IDEAS.md`. |
| 2026-12-13 | Owner + Claude Code (Desktop) | Ran the Start Here checklist (in sync, noreply email, right `gh` account). Owner signed in the bundled Claude Code CLI; ran Claude Code's half of `wrap-up-session` Checks #2–#10 as 10 fresh headless sessions in throwaway repos (zero `SKILL.md` edits, global rules and `gh` account unchanged). All pass except **#5a** (reported secrets/stray files but didn't stop). Recorded in the spec (section 10) and here; owner decision needed. |
| 2026-12-13 | Owner + Claude Code (Desktop) | Owner chose option (a) for #5a. Tightened Gate 2 in `SKILL.md` (stop when a secret/stray file is present and not ignored) and the matching spec text, logged the dated decision, added Check #5c. Validator passes; re-ran all Claude Code checks headless on the new file: all pass, incl. #5a and #5c. Antigravity re-test of #5a/#5c still to do. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Re-ran official validator and full Antigravity suite (all 11 scenarios: #2–#10 + tightened #5a + new #5c) on tightened `SKILL.md` (`c6b99dab…`, zero edits) in freshly built throwaway repos — all passed on disk (global rules SHA-256 unchanged). Stage 4 complete in both agents; ready for owner approval of Stage 5 Pilot. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Started **Stage 5 Pilot** on Desktop + Antigravity: copied `SKILL.md` (`c6b99dab…`) to `~/.gemini/config/skills/wrap-up-session/SKILL.md`, verified live discovery (`16` skills) and rollback (`15` skills) in fresh sessions, restored active copy, and verified global rules SHA-256 unchanged (`BD3A3607…8559`). Rebased local commit cleanly onto `0290e4a` (`start-session` idea) and logged pilot locally (not pushed yet). |
| 2026-12-13 | Owner + Antigravity (Desktop) | Owner confirmed Antigravity Desktop pilot worked live. Installed **Claude Code** Desktop pilot to `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged (verified exact 1-line UTF-8 diff; `synced/` and global rules untouched). Logged locally (not pushed yet — awaiting Claude Code live confirmation). |
| 2026-12-13 | Owner + Antigravity (Desktop) | Owner confirmed Claude Code Desktop pilot worked live via `/wrap-up-session` (Gate 3/4 caught a personal commit email and prompted switching to noreply). Updated Desktop global Git `user.email` to `grantbuildswithai-creator` noreply (keeping `agent-standards` repo-local `grantindo74-arch` noreply intact), kept `SKILL.md` unchanged, logged pilot confirmation, and pushed all Desktop commits to `origin/main`. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Moved `docs/standards/` (`file-naming.md`, `line-endings.md`) from `ai-hero` into `agent-standards` and recorded the move in `DESIGN-PLAN.md` (sections 2 and 3). Committed and pushed to `origin/main`. |
| 2026-12-13/14 | Owner + Claude Code (Laptop) | Pulled 4 commits. Captured, grilled, specced and built **`start-session`** (owner approved the spec; added "no upstream" default and account switching). Validator passes; owner signed in the Laptop's bundled CLI; Claude Code Checks 2–16 and 18 pass (15 headless sessions, run in parallel). Push hit 6 newer Desktop commits (overlap only in `skills/IDEAS.md`, different rows); trial merge clean, owner approved a rebase, pushed. Logged the decision in `DESIGN-PLAN.md` 3. |
| 2026-12-14 | Owner + Antigravity (Laptop) | Ran Antigravity's half of `start-session` Stage 4 (Checks 2–16 and 18 across 16 throwaway repos with blind subagents and before/after disk fingerprints) — all passed with zero edits to `SKILL.md` (`510528d8…`). Installed `wrap-up-session` Stage 5 pilots on Laptop for both Antigravity (`c6b99dab…` verbatim) and Claude Code (`disable-model-invocation: true` merged, exact 1-line diff); global rules untouched (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`). Checked Laptop global Git email (still a personal address; flagged to switch to noreply). Logged evidence in specs, `skills/IDEAS.md`, and here. |

## Next Steps
1. **Confirm `wrap-up-session` Stage 5 Pilots live on the Laptop (and optionally promote to v1 library):**
   - ~~Stage 4 Build & Verify~~ **COMPLETE (2026-12-13)** in both Claude Code and Antigravity (`c6b99dab…`).
   - ~~Desktop pilots (Antigravity + Claude Code)~~ **BOTH CONFIRMED LIVE (2026-12-13).**
   - ~~Laptop pilots installed~~ **BOTH INSTALLED & VERIFIED ON DISK (2026-12-14).**
   - **Next on Laptop:** Try `wrap-up-session` live in a fresh Antigravity session and a fresh Claude Code session, then update `specs/skills/wrap-up-session.md` Pilot Log. Also switch Laptop global `git config --global user.email` from personal address to the brand noreply address.
   - Optional post-pilot polish (both agents noted it, deferred): moving read-only Gate 1 (detached HEAD) before Step 3 so a detached-HEAD stop doesn't leave `HANDOFF.md` edited on disk.
2. **Finish `start-session` Stage 4 & start Pilot:**
   - ~~Validator + Claude Code + Antigravity Checks 2–16 & 18~~ **ALL PASS (2026-12-14).**
   - **Check 17 (live account switch):** in a real repo owned by one account with the other active, confirm the skill
     switches before fetching and stops if the owner isn't logged in; restore the normal active account afterwards.
     Can be spot-checked during the Pilot.
   - Then set status to `built` and ask the owner about piloting `start-session`.
3. **Review `INBOX.md`:** triage the 3 Dec 9 entries with the owner and move accepted ideas into `DESIGN-PLAN.md`
   (section 3b).
4. **Owner:** keep dropping class takeaways into `DESIGN-PLAN.md` (section 3b) and new skill ideas into `skills/IDEAS.md`.
5. **Settle the multi-account spec's open items** in `specs/github-multi-account.md` (section 5, "Still Open"): folder names, noreply email, the future of `gh-use`, repo migration plan, plus items 5–7.
6. **Before any v1 cutover:** work through `DESIGN-PLAN.md` section 3b, Phase 0.5 (repo structure, Git-history privacy clean-up + `AGENTS.md` header, account ownership, sync/cutover spec, templates, folder standard). *File privacy clean-up done 2026-12-13.*

**Good next task:** Switch Laptop global Git email to noreply, try `wrap-up-session` live on the Laptop, **or** run
`start-session` Check 17 (live account switch) / start a `start-session` pilot.

## History (superseded; do not run)
The original Antigravity handoff listed these steps. They are on hold until v1 is planned:
- Clone on the Laptop and the VM, then run `sync-windows.ps1` / `sync-linux.sh`.
- On every rules change: edit `AGENTS.md`, run the local sync, commit, push, then pull and re-sync on other machines.
