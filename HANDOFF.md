# `agent-standards` — Session Handoff

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3b, Phase 0.5).

## Last Updated
- **Date**: 2026-12-13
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
  - **Windows Desktop**: cloned and synced via `sync-windows.ps1` (2026-12-08, before the planning-stage decision). Global rules files unchanged since (SHA-256 `BD3A3607…8559`, re-verified 2026-12-13 after both pilots). Claude Code loads `~/.claude/CLAUDE.md` automatically (tested 2026-12-13). Repo-local commit email set to `grantindo74-arch` noreply (2026-12-13); machine global `user.email` also switched to `grantbuildswithai-creator` noreply (2026-12-13). Official skill validator (`uvx --from skills-ref agentskills validate`) verified passing here (2026-12-13). **Active pilots installed & confirmed live (2026-12-13):** Antigravity (`~/.gemini/config/skills/wrap-up-session/SKILL.md`, `c6b99dab…`) and Claude Code (`~/.claude/skills/wrap-up-session/SKILL.md`, with `disable-model-invocation: true` merged). No `claude-global` clone on this machine.
  - **Laptop**: cloned, **not synced** (on purpose).
  - **DigitalOcean Linux VM**: not cloned, not synced.
- **Synced to GitHub (`origin/main`)**: Dec 8–9 commits rebased and pushed (`7b32aa9`); the `wrap-up-session` spec + build + adapter are pushed (`2b59b7e`, checked against `origin/main` on 2026-12-12).
- **`wrap-up-session` Stage 4 status (tested vs. untested):**
  - **Built:** `specs/skills/wrap-up-session.md`, `skills/wrap-up-session/SKILL.md` (127 lines, open-spec frontmatter only), `adapters/claude-code/wrap-up-session.yaml` (`disable-model-invocation: true`), and `adapters/README.md`.
  - **Tested:** Offline Python check against open Agent Skills spec + pan-agent/privacy rules passed (`0 errors`). **Official validator passed (Check #1):** Laptop (2026-12-12) and Desktop (2026-12-13, including after Gate 2 tightening), `uvx --from skills-ref agentskills validate ./skills/wrap-up-session` → `Valid skill`, exit 0. **Two-agent behavioral Checks #2–#10 + #5c ALL PASS on tightened `SKILL.md` (SHA-256 `c6b99dab…`, 2026-12-13, Desktop):** after Claude Code caught a Gate 2 wording gap on #5a and the owner chose option (a) to tighten Gate 2, **both Claude Code (headless) and Antigravity (blind subagents)** re-ran all checks including tightened **#5a** and new **#5c** (ignored `.env` must not stop) with zero edits to `SKILL.md` — **100% pass in both agents**. Full evidence in `specs/skills/wrap-up-session.md` (section 10).
  - **Validator gotcha (for every skill):** the package is `skills-ref` (v0.1.1, Anthropic, `anthropics/agentskills`) but its command is `agentskills`. `uvx skills-ref validate ...` fails. The correct command is now in `specs/skills/_TEMPLATE.md` and `DESIGN-PLAN.md` section 3c.
  - **Stage 5 Pilots on Windows Desktop (2026-12-13 — BOTH CONFIRMED LIVE):**
    - **Antigravity:** Copied `skills/wrap-up-session/SKILL.md` (`c6b99dab…`) verbatim into `~/.gemini/config/skills/wrap-up-session/SKILL.md` (discovery + rollback verified; global rules untouched `BD3A3607…8559`). **Confirmed live in a real session (2026-12-13).**
    - **Claude Code:** Copied `SKILL.md` into `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged from `adapters/claude-code/wrap-up-session.yaml` (exact 1-line UTF-8 diff verified; `~/.claude/skills/synced/` and global rules untouched). **Confirmed live via `/wrap-up-session` in a real repo (2026-12-13) — Gate 3/4 caught a personal commit email and prompted switching to noreply.**
  - **Untested:** live `gh auth switch` behavior and **Laptop** pilots. All Desktop commits pushed to `origin/main`.
  - **Side note:** the bundled Claude Code CLI on the Desktop is now signed in (owner, 2026-12-13, Claude plan). That created `~/.claude/skills/synced/` (Anthropic's account-synced built-in skills), unrelated to `wrap-up-session`.

## Session Log *(rolling — last 5–10 sessions; older entries in Git history)*
| Date | Who | What |
| :--- | :--- | :--- |
| 2026-12-12 | Owner + Antigravity (Laptop) | Rebased & pushed pending Dec 8 skill-pipeline commits cleanly onto Dec 9 `INBOX.md` commits. Grilled, finalized, and got owner approval for `specs/skills/wrap-up-session.md` (5 safety gates, `tested vs. untested` logging, 5–10 row rolling log, live auto-deploy pause, `gh` auto-switch, `INBOX.md`/Drive hooks). Built `skills/wrap-up-session/SKILL.md` (126 lines, offline spec/privacy checks passed) and `adapters/claude-code/wrap-up-session.yaml`. |
| 2026-12-12 | Owner + Claude Code (Laptop) | Ran the official validator on `wrap-up-session`: passed. Found the package/command name mix-up (`skills-ref` vs. `agentskills`) and recorded the correct command in the spec template, `DESIGN-PLAN.md` 3c (open question 1 answered) and the skill's spec. Fixed a stray space in the skill's `description` ("account/ live-deploy"). |
| 2026-12-13 | Owner + Claude Code (Desktop) | Found the Desktop clone 11 commits behind; pulled. Confirmed Claude Code auto-loads the global rules. Ran the approved privacy & stale-docs cleanup (`DESIGN-PLAN.md` 3d): Desktop commit email → noreply; emails and private repo names removed from `AGENT-BRIEFING.md`; planning-stage warning added to `README.md`; "private" labels, Goal, layout, risks and check #1 fixed in `DESIGN-PLAN.md`; "Start Here" checklist added here for Antigravity and other agents. Owner decided `AGENTS.md` stays unchanged until v1. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Verified official validator passes on Desktop (`Valid skill`), verified Antigravity user-level skills path (`~/.gemini/config/skills/<name>/SKILL.md`) in `DESIGN-PLAN.md` 3c, and ran Antigravity's half of `wrap-up-session` Checks #2–#10 verbatim in 10 isolated throwaway repos with local bare remotes — all passed (global rules SHA-256 unchanged). Recorded results in `specs/skills/wrap-up-session.md` and `skills/IDEAS.md`. |
| 2026-12-13 | Owner + Claude Code (Desktop) | Ran the Start Here checklist (in sync, noreply email, right `gh` account). Owner signed in the bundled Claude Code CLI; ran Claude Code's half of `wrap-up-session` Checks #2–#10 as 10 fresh headless sessions in throwaway repos (zero `SKILL.md` edits, global rules and `gh` account unchanged). All pass except **#5a** (reported secrets/stray files but didn't stop). Recorded in the spec (section 10) and here; owner decision needed. |
| 2026-12-13 | Owner + Claude Code (Desktop) | Owner chose option (a) for #5a. Tightened Gate 2 in `SKILL.md` (stop when a secret/stray file is present and not ignored) and the matching spec text, logged the dated decision, added Check #5c. Validator passes; re-ran all Claude Code checks headless on the new file: all pass, incl. #5a and #5c. Antigravity re-test of #5a/#5c still to do. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Re-ran official validator and full Antigravity suite (all 11 scenarios: #2–#10 + tightened #5a + new #5c) on tightened `SKILL.md` (`c6b99dab…`, zero edits) in freshly built throwaway repos — all passed on disk (global rules SHA-256 unchanged). Stage 4 complete in both agents; ready for owner approval of Stage 5 Pilot. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Started **Stage 5 Pilot** on Desktop + Antigravity: copied `SKILL.md` (`c6b99dab…`) to `~/.gemini/config/skills/wrap-up-session/SKILL.md`, verified live discovery (`16` skills) and rollback (`15` skills) in fresh sessions, restored active copy, and verified global rules SHA-256 unchanged (`BD3A3607…8559`). Rebased local commit cleanly onto `0290e4a` (`start-session` idea) and logged pilot locally (not pushed yet). |
| 2026-12-13 | Owner + Antigravity (Desktop) | Owner confirmed Antigravity Desktop pilot worked live. Installed **Claude Code** Desktop pilot to `~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged (verified exact 1-line UTF-8 diff; `synced/` and global rules untouched). Logged locally (not pushed yet — awaiting Claude Code live confirmation). |
| 2026-12-13 | Owner + Antigravity (Desktop) | Owner confirmed Claude Code Desktop pilot worked live via `/wrap-up-session` (Gate 3/4 caught a personal commit email and prompted switching to noreply). Updated Desktop global Git `user.email` to `grantbuildswithai-creator` noreply (keeping `agent-standards` repo-local `grantindo74-arch` noreply intact), kept `SKILL.md` unchanged, logged pilot confirmation, and pushed all Desktop commits to `origin/main`. |

## Next Steps
1. **Expand `wrap-up-session` Stage 5 Pilot to the Laptop (and optionally promote to v1 library):**
   - ~~Stage 4 Build & Verify~~ **COMPLETE (2026-12-13)** in both Claude Code and Antigravity (`c6b99dab…`).
   - ~~Desktop pilots (Antigravity + Claude Code)~~ **BOTH CONFIRMED LIVE (2026-12-13).**
   - **Next on Laptop:** Pull `origin/main`, then copy `skills/wrap-up-session/SKILL.md` to Antigravity (`~/.gemini/config/skills/wrap-up-session/SKILL.md`) and/or Claude Code (`~/.claude/skills/wrap-up-session/SKILL.md` with `disable-model-invocation: true` merged), never overwriting existing folders and never touching global rules; log results in `specs/skills/wrap-up-session.md` Pilot Log. Also check Laptop global `git config --global user.email` is a noreply address.
   - Optional post-pilot polish (both agents noted it, deferred): moving read-only Gate 1 (detached HEAD) before Step 3 so a detached-HEAD stop doesn't leave `HANDOFF.md` edited on disk.
2. **Next skill or inbox cleanup (owner's choice now that `wrap-up-session` is live on Desktop):**
   - **Grill `start-session`** (the partner skill in `skills/IDEAS.md`: fetch + show incoming + fast-forward pull + point to `HANDOFF.md`), **and/or**
   - **Review `INBOX.md`:** Triage the 3 Dec 9 entries in `INBOX.md` with the owner and move accepted ideas into `DESIGN-PLAN.md` (section 3b).
3. **Owner:** keep dropping class takeaways into `DESIGN-PLAN.md` (section 3b) and new skill ideas into `skills/IDEAS.md`.
4. **Settle the multi-account spec's open items** in `specs/github-multi-account.md` (section 5, "Still Open"): folder names, noreply email, the future of `gh-use`, repo migration plan, plus items 5–7.
5. **Before any v1 cutover:** work through `DESIGN-PLAN.md` section 3b, Phase 0.5 (repo structure, Git-history privacy clean-up + `AGENTS.md` header, account ownership, sync/cutover spec, templates, folder standard). *File privacy clean-up done 2026-12-13.*

**Good next task (either agent):** install the `wrap-up-session` pilot on the **Laptop** (step 1), **or** grill `start-session` / triage `INBOX.md` (step 2).

## History (superseded; do not run)
The original Antigravity handoff listed these steps. They are on hold until v1 is planned:
- Clone on the Laptop and the VM, then run `sync-windows.ps1` / `sync-linux.sh`.
- On every rules change: edit `AGENTS.md`, run the local sync, commit, push, then pull and re-sync on other machines.
