# `agent-standards` — Session Handoff

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3b, Phase 0.5).

## Last Updated
- **Date**: 2026-12-13
- **Tool**: Claude Code, on the Windows Desktop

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
  - **Windows Desktop**: cloned and synced via `sync-windows.ps1` (2026-12-08, before the planning-stage decision). Global rules files unchanged since (SHA-256 `BD3A3607…8559`, re-verified 2026-12-13). Claude Code loads `~/.claude/CLAUDE.md` automatically (tested 2026-12-13). Commit email set to noreply (2026-12-13). Official skill validator (`uvx --from skills-ref agentskills validate`) verified passing here (2026-12-13). No `claude-global` clone on this machine.
  - **Laptop**: cloned, **not synced** (on purpose).
  - **DigitalOcean Linux VM**: not cloned, not synced.
- **Synced to GitHub (`origin/main`)**: Dec 8–9 commits rebased and pushed (`7b32aa9`); the `wrap-up-session` spec + build + adapter are pushed (`2b59b7e`, checked against `origin/main` on 2026-12-12).
- **`wrap-up-session` Stage 4 status (tested vs. untested):**
  - **Built:** `specs/skills/wrap-up-session.md`, `skills/wrap-up-session/SKILL.md` (127 lines, open-spec frontmatter only), `adapters/claude-code/wrap-up-session.yaml` (`disable-model-invocation: true`), and `adapters/README.md`.
  - **Tested:** Offline Python check against open Agent Skills spec + pan-agent/privacy rules passed (`0 errors`). **Official validator passed (Check #1):** Laptop (2026-12-12) and Desktop (2026-12-13), `uvx --from skills-ref agentskills validate ./skills/wrap-up-session` → `Valid skill`, exit 0. **Antigravity behavioral Checks #2–#10 passed (2026-12-13, Desktop):** tested verbatim (zero edits to `SKILL.md`) across 10 isolated throwaway repos with local bare remotes; full results in `specs/skills/wrap-up-session.md` (section 10). **Claude Code Checks #2–#10 (2026-12-13, Desktop):** 10 fresh headless Claude Code sessions, `SKILL.md` verbatim at project level; skill loaded natively in all 9 wrap-up runs and stayed quiet in the manual-only run. **All pass except #5a:** with an untracked `.env` and `.bak`, Claude Code left them out, reported them, but still committed and pushed the other files instead of stopping (Antigravity stopped). Cause: Gate 2's "would be included" wording allows both readings. **Fixed 2026-12-13 (owner chose option (a)):** Gate 2 now stops whenever a secret/stray file is *present* (not ignored), staged or not; ignored files don't trigger it. Validator passes on the new file (SHA-256 `c6b99dab…`), and Claude Code re-ran **all** checks plus new **#5c** (ignored `.env` must not stop): **all pass**. Details in spec section 10.
  - **Validator gotcha (for every skill):** the package is `skills-ref` (v0.1.1, Anthropic, `anthropics/agentskills`) but its command is `agentskills`. `uvx skills-ref validate ...` fails. The correct command is now in `specs/skills/_TEMPLATE.md` and `DESIGN-PLAN.md` section 3c.
  - **Untested:** live `gh auth switch` behavior (blocked on purpose in both agents' tests). **Antigravity on the tightened `SKILL.md`** (its earlier passes were on the previous version). Nothing installed to any user-level skills folder yet. **Stage 5 Pilot waits on Antigravity re-running #5a and #5c** (Next Steps, item 1).
  - **Side note:** the bundled Claude Code CLI on the Desktop is now signed in (owner, 2026-12-13, Claude plan). That created `~/.claude/skills/synced/` (Anthropic's account-synced built-in skills), unrelated to `wrap-up-session`.

## Session Log *(rolling — last 5–10 sessions; older entries in Git history)*
| Date | Who | What |
| :--- | :--- | :--- |
| 2026-12-08 | Owner + Claude Code | Spec updated: added open items 5–7 (Windows must use system OpenSSH; `IdentitiesOnly=yes`; keys for background jobs/AI agents and the VM user security choice), recorded "identity by folder, not by repo owner", and added pass/fail checks 6–7 (private clone per account; GitHub email-privacy settings). |
| 2026-12-08 | Owner + Antigravity | Consolidated the v0 Idea Inbox and staged roadmap into `DESIGN-PLAN.md` (section 3b) and deleted redundant `ROADMAP.md` with owner approval; added the **Session Wrap-Up `SKILL.md`** idea to the v0 Idea Inbox; reconciled this handoff. |
| 2026-12-08 | Owner + Claude Code (Laptop, night) | Owner chose this repo for general (not project-specific) skill planning and decided single skills may be **piloted** before v1. Drafted the skill pipeline plan (Idea → Grill → Spec → Build → Pilot, pilot rules, spec template, pass/fail checks) in `DESIGN-PLAN.md` section 3c. **Awaiting owner go-ahead; nothing built.** |
| 2026-12-08 | Owner + Claude Code (Laptop, night) | Owner **approved** the pipeline. Created `skills/IDEAS.md` (idea inbox with Gate 0 public-repo check) and `specs/skills/_TEMPLATE.md`. First ideas logged: `wrap-up-session` (owner's first pick; owner set the name to `wrap-up-session`) and `github-account-check` (from the multi-account spec). |
| 2026-12-12 | Owner + Antigravity (Laptop) | Rebased & pushed pending Dec 8 skill-pipeline commits cleanly onto Dec 9 `INBOX.md` commits. Grilled, finalized, and got owner approval for `specs/skills/wrap-up-session.md` (5 safety gates, `tested vs. untested` logging, 5–10 row rolling log, live auto-deploy pause, `gh` auto-switch, `INBOX.md`/Drive hooks). Built `skills/wrap-up-session/SKILL.md` (126 lines, offline spec/privacy checks passed) and `adapters/claude-code/wrap-up-session.yaml`. |
| 2026-12-12 | Owner + Claude Code (Laptop) | Ran the official validator on `wrap-up-session`: passed. Found the package/command name mix-up (`skills-ref` vs. `agentskills`) and recorded the correct command in the spec template, `DESIGN-PLAN.md` 3c (open question 1 answered) and the skill's spec. Fixed a stray space in the skill's `description` ("account/ live-deploy"). |
| 2026-12-13 | Owner + Claude Code (Desktop) | Found the Desktop clone 11 commits behind; pulled. Confirmed Claude Code auto-loads the global rules. Ran the approved privacy & stale-docs cleanup (`DESIGN-PLAN.md` 3d): Desktop commit email → noreply; emails and private repo names removed from `AGENT-BRIEFING.md`; planning-stage warning added to `README.md`; "private" labels, Goal, layout, risks and check #1 fixed in `DESIGN-PLAN.md`; "Start Here" checklist added here for Antigravity and other agents. Owner decided `AGENTS.md` stays unchanged until v1. |
| 2026-12-13 | Owner + Antigravity (Desktop) | Verified official validator passes on Desktop (`Valid skill`), verified Antigravity user-level skills path (`~/.gemini/config/skills/<name>/SKILL.md`) in `DESIGN-PLAN.md` 3c, and ran Antigravity's half of `wrap-up-session` Checks #2–#10 verbatim in 10 isolated throwaway repos with local bare remotes — all passed (global rules SHA-256 unchanged). Recorded results in `specs/skills/wrap-up-session.md` and `skills/IDEAS.md`. |
| 2026-12-13 | Owner + Claude Code (Desktop) | Ran the Start Here checklist (in sync, noreply email, right `gh` account). Owner signed in the bundled Claude Code CLI; ran Claude Code's half of `wrap-up-session` Checks #2–#10 as 10 fresh headless sessions in throwaway repos (zero `SKILL.md` edits, global rules and `gh` account unchanged). All pass except **#5a** (reported secrets/stray files but didn't stop). Recorded in the spec (section 10) and here; owner decision needed. |
| 2026-12-13 | Owner + Claude Code (Desktop) | Owner chose option (a) for #5a. Tightened Gate 2 in `SKILL.md` (stop when a secret/stray file is present and not ignored) and the matching spec text, logged the dated decision, added Check #5c. Validator passes; re-ran all Claude Code checks headless on the new file: all pass, incl. #5a and #5c. Antigravity re-test of #5a/#5c still to do. |

## Next Steps
1. **Finish testing `wrap-up-session` (complete Stage 4):**
   - ~~Run the official validator~~ Done 2026-12-12 (Laptop) and 2026-12-13 (Desktop) — passed. Re-run after any `SKILL.md` edit: `uvx --from skills-ref agentskills validate ./skills/wrap-up-session`.
   - ~~Antigravity Checks #2–#10~~ Done 2026-12-13 (Desktop) — all passed with zero edits to `SKILL.md`.
   - ~~Claude Code Checks #2–#10~~ Done 2026-12-13 (Desktop) — all pass except **#5a**.
   - ~~Owner decision on #5a~~ Option (a) chosen 2026-12-13; Gate 2 tightened; Claude Code re-ran all checks + #5c: all pass.
   - **Remaining — Antigravity:** re-run **#5a** and the new **#5c** (`specs/skills/wrap-up-session.md`, section 10) on the tightened `SKILL.md` (SHA-256 `c6b99dab…`), zero edits. Antigravity's other checks don't need repeating unless the owner wants a full re-run.
   - Then get owner approval for **Stage 5 (Pilot)** on the Laptop (copy to one tool's user-level skills folder, never touching global rules).
   - Optional polish (both agents saw it, not done): when Gate 1 stops on detached HEAD, notes files are already edited. Moving Gate 1 before Step 3 would need another `SKILL.md` edit and re-test in both agents.
2. **Review `INBOX.md`:** Review the 3 Dec 9 entries in `INBOX.md` in a focused `agent-standards` session and move accepted ideas into `DESIGN-PLAN.md` (section 3b).
3. **Owner:** keep dropping class takeaways into `DESIGN-PLAN.md` (section 3b) and new skill ideas into `skills/IDEAS.md`.
4. **Settle the multi-account spec's open items** in `specs/github-multi-account.md` (section 5, "Still Open"): folder names, noreply email, the future of `gh-use`, repo migration plan, plus items 5–7.
5. **Before any v1 cutover:** work through `DESIGN-PLAN.md` section 3b, Phase 0.5 (repo structure, Git-history privacy clean-up + `AGENTS.md` header, account ownership, sync/cutover spec, templates, folder standard). *File privacy clean-up done 2026-12-13.*

**Good next task for Antigravity:** re-run #5a and #5c on the tightened `SKILL.md` (step 1). **For either agent:** step 2 (triage the 3 entries in `INBOX.md` with the owner).

## History (superseded; do not run)
The original Antigravity handoff listed these steps. They are on hold until v1 is planned:
- Clone on the Laptop and the VM, then run `sync-windows.ps1` / `sync-linux.sh`.
- On every rules change: edit `AGENTS.md`, run the local sync, commit, push, then pull and re-sync on other machines.
