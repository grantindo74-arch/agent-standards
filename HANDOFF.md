# `agent-standards` — Session Handoff

> **⚠️ PLANNING STAGE (decided by the owner, 2026-12-08).** This repo is where the global rules are being
> planned, by several agents. It is **not live yet**. **Do not run `sync-windows.ps1` or `sync-linux.sh`** on the
> laptop or the DigitalOcean VM: there, `~/.claude/CLAUDE.md` already points to the live rules in the
> `claude-global` repo, plus machine-only notes, and the sync would overwrite them. Any "run the sync" step
> waits until the switch-over from `claude-global` is planned (see `DESIGN-PLAN.md`, section 3b, Phase 0.5).

## Last Updated
- **Date**: 2026-12-08 (evening)
- **Tool**: Antigravity, on the Laptop (reconciled with Claude Code's evening update)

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
- **Synced to GitHub (`origin/main`)**: Laptop planning updates (`DESIGN-PLAN.md`, `HANDOFF.md`, `specs/github-multi-account.md`) committed and pushed (`2026-12-08`); `ROADMAP.md` was folded into `DESIGN-PLAN.md` section 3b and deleted with owner approval.

## Session Log — 2026-12-08
| Who | What |
| :--- | :--- |
| Claude Code (Laptop) | Read the handoff and flagged three stale points: "sync" steps vs. the planning-stage warning, "private" vs. public, "Laptop not cloned". |
| Owner + Claude Code | Recorded the mission and version stage (v0 / -1, v1 = launch) in `DESIGN-PLAN.md` and here. |
| Owner + Claude Code (Laptop, late) | Owner decided skills must be pan-agent. Added the rule, with spec evidence, to the v0 Idea Inbox and a dated decision in `DESIGN-PLAN.md` section 3. |
| Owner + Antigravity | Inspected `claude-global` read-only; recorded the 4 v1 architectural principles (`AGENTS.md` + `@AGENTS.md`, `SKILL.md`, progressive disclosure, portable core vs. tool adapters) and created `specs/github-multi-account.md`; owner approved **Option C** in principle (deferred to v1, VM needs both accounts). |
| Claude Code (Laptop) | Reviewed the spec and tested its core claims in a throwaway sandbox (not the real Git config): folder-based identity, fail-closed commits, and the folder's SSH setting during `git clone` all worked on Git 2.55. |
| Owner + Claude Code | Spec updated: added open items 5–7 (Windows must use system OpenSSH; `IdentitiesOnly=yes`; keys for background jobs/AI agents and the VM user security choice), recorded "identity by folder, not by repo owner", and added pass/fail checks 6–7 (private clone per account; GitHub email-privacy settings). |
| Owner + Antigravity | Consolidated the v0 Idea Inbox and staged roadmap into `DESIGN-PLAN.md` (section 3b) and deleted redundant `ROADMAP.md` with owner approval; added the **Session Wrap-Up `SKILL.md`** idea to the v0 Idea Inbox; reconciled this handoff. |
| Owner + Claude Code (Laptop, night) | Owner chose this repo for general (not project-specific) skill planning and decided single skills may be **piloted** before v1. Drafted the skill pipeline plan (Idea → Grill → Spec → Build → Pilot, pilot rules, spec template, pass/fail checks) in `DESIGN-PLAN.md` section 3c. **Awaiting owner go-ahead; nothing built.** |
| Owner + Claude Code (Laptop, night) | Owner **approved** the pipeline. Created `skills/IDEAS.md` (idea inbox with Gate 0 public-repo check) and `specs/skills/_TEMPLATE.md`. First ideas logged: `wrap-up-session` (owner's first pick; owner set the name to `wrap-up-session`) and `github-account-check` (from the multi-account spec). |

## Next Steps
1. **Owner:** keep learning; drop class takeaways and skill ideas into the **v0 Idea Inbox** in `DESIGN-PLAN.md` (section 3b).
2. **Grill `wrap-up-session`** (stage 2), then write its spec from `specs/skills/_TEMPLATE.md` (stage 3). Add new skill ideas to `skills/IDEAS.md` any time.
3. **Settle the spec's open items** in `specs/github-multi-account.md` (section 5, "Still Open"): folder names, noreply email, the future of `gh-use`, repo migration plan, plus items 5–7.
4. **Before any cutover:** work through `DESIGN-PLAN.md` section 3b, Phase 0.5 (repo structure, privacy clean-up, account ownership, sync/cutover spec, templates, folder standard).

## History (superseded; do not run)
The original Antigravity handoff listed these steps. They are on hold until v1 is planned:
- Clone on the Laptop and the VM, then run `sync-windows.ps1` / `sync-linux.sh`.
- On every rules change: edit `AGENTS.md`, run the local sync, commit, push, then pull and re-sync on other machines.
