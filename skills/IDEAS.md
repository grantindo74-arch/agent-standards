# Skill Ideas Inbox

Stage 1 of the skill pipeline (`DESIGN-PLAN.md`, section 3c): **Idea → Grill → Spec → Build → Pilot**.
Capture ideas here quickly; polish comes later, in the grill and the spec.

> **⚠️ This repo is public.** Before adding an idea, apply **Gate 0**:
> - **Belongs here:** general workflow skills that would help in *any* project.
> - **Doesn't belong here:** skills tied to one project, real people, family, private businesses or private
>   repos. Put those in that project's own repo (`.agents/skills/<name>/`) instead.

## How to add an idea
- Add one row to the table below. A rough sentence is fine.
- **Name:** lowercase words joined by hyphens (e.g., `wrap-up-session`). It becomes the skill's folder name, so the
  open standard's rules apply: up to 64 characters, letters, digits and single hyphens only.
- **Status** moves along: `idea → grilled → spec'd → built → piloting → library` (or `dropped`).
- Once an idea is grilled, its spec lives at `specs/skills/<name>.md`; link it in the Spec column.

## Ideas

| Name | What it does | When you'd use it | Added | Status | Spec |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `wrap-up-session` | *(Name set by owner 2026-12-08: `wrap-up-session`.)* Owner's words: "so sessions wrap up the same way cleanly and I don't forget to update things." Ends a work session the same way in every tool: updates `HANDOFF.md`, logs dated decisions in `DESIGN-PLAN.md`/`AGENTS.md`, checks secrets/privacy/account/live-deploy, commits, and pushes (with safe remote-drift handling). | Only when asked ("wrap up", "end session", "update handoff"), in any initialized project. | 2026-12-08 | piloting *(Desktop confirmed live 2026-12-13 & Laptop confirmed live 2026-12-14 in both Antigravity & Claude Code; ready for owner decision to promote to v1 library)* | [specs/skills/wrap-up-session.md](../specs/skills/wrap-up-session.md) |
| `github-account-check` | Checks which GitHub account the `gh` tool is using and switches it only for `gh` commands (Git itself picks the account by folder). Pan-agent replacement for the current tool-specific switcher; works both pre-v1 and after v1. | Before `gh` CLI commands (`gh repo create`, `gh pr`, `gh issue`, `gh api`) or when asked to check/switch GitHub accounts. | 2026-12-08 | piloting *(Stage 4 complete 2026-12-16: validator + Checks 2–13 all pass in both Antigravity & Claude Code; Desktop pilots installed in both tools 2026-12-16, awaiting live confirmation)* | [specs/skills/github-account-check.md](../specs/skills/github-account-check.md) (related: [specs/github-multi-account.md](../specs/github-multi-account.md)) |
| `start-session` | *(Name confirmed by owner at the grill, 2026-12-13.)* Owner's words: "starting a session fresh with latest github fetch and pull." The partner of `wrap-up-session`: starts every session the same way in every tool. Fetches from GitHub, shows what's new before changing anything, then fast-forward pulls (stops safely if there are local changes or the copies have split), and points to `HANDOFF.md` for what's next. | At the start of a work session in any initialized project ("start session", "git refresh", "get up to date"). | 2026-12-13 | piloting *(Stage 4 complete 2026-12-14; Laptop & Desktop both confirmed live in both Antigravity & Claude Code 2026-12-14; ready for owner decision to promote to v1 library)* | [specs/skills/start-session.md](../specs/skills/start-session.md) |

## Dropped ideas
*(Move rows here with a one-line reason, so the same idea isn't re-proposed later.)*
