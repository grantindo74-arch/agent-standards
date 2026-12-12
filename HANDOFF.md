# `agent-standards` — Session Handoff

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3b, Phase 0.5).

## Last Updated
- **Date**: 2026-12-12
- **Tool**: Claude Code, on the Laptop

## Stage (owner, 2026-12-08)
**Version 0 / -1: idea-gathering only.** Most planning happens in other repos, informed by two classes the owner is
taking on working with AI agents. Version 1 launches standard `AGENTS.md` files and `SKILL.md` skills across all
workspaces. Dated decisions are in `DESIGN-PLAN.md` section 3; the v0 Idea Inbox and staged path to v1 are in `DESIGN-PLAN.md` section 3b.

## Current State
- **Repo**: `grantindo74-arch/agent-standards`, made **public** on 2026-12-08 (privacy clean-up still to do: see `DESIGN-PLAN.md`, section 3b, Phase 0.5).
- **Clones**:
  - **Windows Desktop**: cloned and synced via `sync-windows.ps1` (2026-12-08, before the planning-stage decision).
  - **Laptop**: cloned, **not synced** (on purpose).
  - **DigitalOcean Linux VM**: not cloned, not synced.
- **Synced to GitHub (`origin/main`)**: Dec 8–9 commits rebased and pushed (`7b32aa9`); the `wrap-up-session` spec + build + adapter are pushed (`2b59b7e`, checked against `origin/main` on 2026-12-12).
- **`wrap-up-session` Stage 4 status (tested vs. untested):**
  - **Built:** `specs/skills/wrap-up-session.md`, `skills/wrap-up-session/SKILL.md` (127 lines, open-spec frontmatter only), `adapters/claude-code/wrap-up-session.yaml` (`disable-model-invocation: true`), and `adapters/README.md`.
  - **Tested:** Offline Python check against open Agent Skills spec + pan-agent/privacy rules passed (`0 errors`). **Official validator passed (Check #1, 2026-12-12, Laptop):** `uvx --from skills-ref agentskills validate ./skills/wrap-up-session` → `Valid skill`, exit 0 (re-run after the description typo fix).
  - **Validator gotcha (for every skill):** the package is `skills-ref` (v0.1.1, Anthropic, `anthropics/agentskills`) but its command is `agentskills`. `uvx skills-ref validate ...` fails. The correct command is now in `specs/skills/_TEMPLATE.md` and `DESIGN-PLAN.md` section 3c.
  - **Untested:** Behavioral Checks #2–#10 across two agents (Antigravity + Claude Code). Nothing installed to any user-level skills folder yet (Stage 5 Pilot waits on these tests).

## Session Log *(rolling — last 5–10 sessions; older entries in Git history)*
| Date | Who | What |
| :--- | :--- | :--- |
| 2026-12-08 | Claude Code (Laptop) | Read the handoff and flagged three stale points: "sync" steps vs. the planning-stage warning, "private" vs. public, "Laptop not cloned". |
| 2026-12-08 | Owner + Claude Code | Recorded the mission and version stage (v0 / -1, v1 = launch) in `DESIGN-PLAN.md` and here. |
| 2026-12-08 | Owner + Claude Code (Laptop, late) | Owner decided skills must be pan-agent. Added the rule, with spec evidence, to the v0 Idea Inbox and a dated decision in `DESIGN-PLAN.md` section 3. |
| 2026-12-08 | Owner + Antigravity | Inspected `claude-global` read-only; recorded the 4 v1 architectural principles (`AGENTS.md` + `@AGENTS.md`, `SKILL.md`, progressive disclosure, portable core vs. tool adapters) and created `specs/github-multi-account.md`; owner approved **Option C** in principle (deferred to v1, VM needs both accounts). |
| 2026-12-08 | Claude Code (Laptop) | Reviewed the spec and tested its core claims in a throwaway sandbox (not the real Git config): folder-based identity, fail-closed commits, and the folder's SSH setting during `git clone` all worked on Git 2.55. |
| 2026-12-08 | Owner + Claude Code | Spec updated: added open items 5–7 (Windows must use system OpenSSH; `IdentitiesOnly=yes`; keys for background jobs/AI agents and the VM user security choice), recorded "identity by folder, not by repo owner", and added pass/fail checks 6–7 (private clone per account; GitHub email-privacy settings). |
| 2026-12-08 | Owner + Antigravity | Consolidated the v0 Idea Inbox and staged roadmap into `DESIGN-PLAN.md` (section 3b) and deleted redundant `ROADMAP.md` with owner approval; added the **Session Wrap-Up `SKILL.md`** idea to the v0 Idea Inbox; reconciled this handoff. |
| 2026-12-08 | Owner + Claude Code (Laptop, night) | Owner chose this repo for general (not project-specific) skill planning and decided single skills may be **piloted** before v1. Drafted the skill pipeline plan (Idea → Grill → Spec → Build → Pilot, pilot rules, spec template, pass/fail checks) in `DESIGN-PLAN.md` section 3c. **Awaiting owner go-ahead; nothing built.** |
| 2026-12-08 | Owner + Claude Code (Laptop, night) | Owner **approved** the pipeline. Created `skills/IDEAS.md` (idea inbox with Gate 0 public-repo check) and `specs/skills/_TEMPLATE.md`. First ideas logged: `wrap-up-session` (owner's first pick; owner set the name to `wrap-up-session`) and `github-account-check` (from the multi-account spec). |
| 2026-12-12 | Owner + Antigravity (Laptop) | Rebased & pushed pending Dec 8 skill-pipeline commits cleanly onto Dec 9 `INBOX.md` commits. Grilled, finalized, and got owner approval for `specs/skills/wrap-up-session.md` (5 safety gates, `tested vs. untested` logging, 5–10 row rolling log, live auto-deploy pause, `gh` auto-switch, `INBOX.md`/Drive hooks). Built `skills/wrap-up-session/SKILL.md` (126 lines, offline spec/privacy checks passed) and `adapters/claude-code/wrap-up-session.yaml`. |
| 2026-12-12 | Owner + Claude Code (Laptop) | Ran the official validator on `wrap-up-session`: passed. Found the package/command name mix-up (`skills-ref` vs. `agentskills`) and recorded the correct command in the spec template, `DESIGN-PLAN.md` 3c (open question 1 answered) and the skill's spec. Fixed a stray space in the skill's `description` ("account/ live-deploy"). |

## Next Steps
1. **Validate & test `wrap-up-session` (finish Stage 4):**
   - ~~Run the official validator~~ Done 2026-12-12 (passed). Re-run after any `SKILL.md` edit: `uvx --from skills-ref agentskills validate ./skills/wrap-up-session`.
   - Review and test `skills/wrap-up-session/SKILL.md` in **both Claude Code and Antigravity** against Checks #2–#10 in `specs/skills/wrap-up-session.md` (throwaway test repo, no edits to `SKILL.md`).
   - Once all checks pass, get owner approval for **Stage 5 (Pilot)** on the Laptop (copy to one tool's user-level skills folder, never touching global rules).
2. **Review `INBOX.md`:** Review the 3 Dec 9 entries in `INBOX.md` in a focused `agent-standards` session and move accepted ideas into `DESIGN-PLAN.md` (section 3b).
3. **Owner:** keep dropping class takeaways into `DESIGN-PLAN.md` (section 3b) and new skill ideas into `skills/IDEAS.md`.
4. **Settle the multi-account spec's open items** in `specs/github-multi-account.md` (section 5, "Still Open"): folder names, noreply email, the future of `gh-use`, repo migration plan, plus items 5–7.
5. **Before any v1 cutover:** work through `DESIGN-PLAN.md` section 3b, Phase 0.5 (repo structure, privacy clean-up, account ownership, sync/cutover spec, templates, folder standard).

## History (superseded; do not run)
The original Antigravity handoff listed these steps. They are on hold until v1 is planned:
- Clone on the Laptop and the VM, then run `sync-windows.ps1` / `sync-linux.sh`.
- On every rules change: edit `AGENTS.md`, run the local sync, commit, push, then pull and re-sync on other machines.
