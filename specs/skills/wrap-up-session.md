# Skill Spec: `wrap-up-session`

> Pipeline: `DESIGN-PLAN.md`, section 3c.  
> **This repo is public:** nothing personal, no private repo names, no emails or tokens.

## 1. Status
- **Status:** built *(draft built 2026-12-12; offline open-spec & privacy checks passed; official validator passed 2026-12-12 (Check #1) — awaiting two-agent Checks #2–#10 before Stage 5: Pilot)*
- **Created:** 2026-12-12 · **Last updated:** 2026-12-12

## 2. Problem
At the end of a work session across different AI coding tools and machines, it is easy to forget to update `HANDOFF.md`, leave important decisions buried in chat instead of `DESIGN-PLAN.md` or `AGENTS.md`, leave uncommitted edits or unpushed commits behind on one device, push unintentionally to a live auto-deploying branch, or let `HANDOFF.md` grow bloated over time—causing drift and wasted context in the next session.

## 3. Trigger (draft `description`)
What the skill does **and** when to use it (under 1024 characters; explicitly user-invoked only):

> Draft: "Wrap up a coding or planning session cleanly across any workspace: log dated decisions into DESIGN-PLAN.md or AGENTS.md, park loose side-ideas in INBOX.md if present, re-read and update HANDOFF.md (including tested vs. untested status and a rolling session log), run workspace/branch/privacy/account/live-deploy checks, commit intended changes, push safely (handling new branches and clean remote drift), and remind about Google Drive deliverables if any. Only run when the user explicitly asks to wrap up, end a session, or update and push handoff state—never trigger automatically on its own."

*(Length: 601 characters — well within the 1024-character open-spec limit.)*

## 4. Inputs and Outputs
- **Reads:**
  - `HANDOFF.md` (required — stop if missing)
  - `AGENTS.md` and `DESIGN-PLAN.md` (if present, to check project rules, live auto-deploy warnings, account expectations, and existing decisions)
  - `INBOX.md` (if present, to see its append format when parking loose side-ideas)
  - Git working tree status, branch/HEAD state, diff, recent commits, branch tracking status, repo-local/global Git author config, and active GitHub CLI auth status (if the folder is a Git repo)
- **Writes or changes:**
  - Updates `HANDOFF.md` (preserving existing banners and other agents' recent session log entries; capping the rolling log at the last 5–10 entries)
  - Appends dated decisions to `DESIGN-PLAN.md` or `AGENTS.md` when real decisions were made during the session
  - Appends loose side-ideas to the bottom of `INBOX.md` (only if `INBOX.md` exists and loose ideas came up)
  - Creates local Git commit(s) and pushes to the remote branch when all safety checks pass
  - Never modifies global config files outside the repo (such as global `AGENTS.md` / `CLAUDE.md`) and never runs global sync scripts

## 5. Steps
Plain, pan-agent instructions (no single agent's tool names):

1. **Preflight — Initialization Check**
   - Check that `HANDOFF.md` exists in the repository root.
   - If `HANDOFF.md` does **not** exist, **stop immediately** and tell the user this project is not initialized for standard handoffs yet. Do not create `HANDOFF.md` automatically.
2. **Capture Session Decisions & Loose Ideas**
   - Review the session for any significant architectural, scope, or workflow decisions not yet recorded in files. If `DESIGN-PLAN.md` (or `AGENTS.md` for ongoing project rules) exists and decisions need recording, re-read the file first, then add concise **dated** entries (`YYYY-MM-DD`) without overwriting recent edits from other agents.
   - If loose side-ideas came up that don't belong in immediate `Next Steps` and `INBOX.md` exists in the repo, append them at the bottom following `INBOX.md`'s existing entry format (keeping them public-safe if the repo is public).
3. **Re-read and Update `HANDOFF.md`**
   - Always re-read `HANDOFF.md` immediately before editing so recent updates from other agents or sessions are preserved.
   - Keep any top-level warnings/banners intact and keep the file concise and scannable with four standard sections:
     - **Last Updated** (date, tool/agent name, generic machine role if helpful)
     - **Current State** (concise status of the repo/work; if code changed, explicitly note what was **tested vs. untested**; reflect that session changes are being committed and pushed)
     - **Session Log** (preserve other agents' recent rows; append one short dated row for this session; trim oldest rows to keep the **last 5–10** rows so `HANDOFF.md` stays lean—Git history preserves older entries)
     - **Next Steps** (clear, ordered next actions)
4. **Inspect Git State, Workspace Tidiness & Safety Gates** *(if not a Git repo, skip Git steps and note that in the final report)*
   - Inspect changed, staged, and untracked files, current branch name, and branch tracking status against the remote.
   - **Gate 1 — Branch & Detached HEAD Check:** Verify the repo is on a named branch. If in **detached HEAD**, **stop immediately** and tell the user before committing or pushing.
   - **Gate 2 — Workspace Tidiness, Secrets & Stray Files:** Inspect file names and diffs.
     - **Stop and ask the user** if any secret file (`.env`, private keys, tokens, credentials) or unintended/temp/scratch file (debug logs, `.bak`, temporary artifacts) would be staged.
     - Note any background dev servers or local processes started in this session that should be stopped.
   - **Gate 3 — Public-Repo Privacy Check:** Determine whether the remote repo is public (from repo metadata or project docs). If public, **stop and ask the user** if any personal email address, private repo name, token, or personal/family detail appears in the staged changes or in the Git commit author (`user.email`).
   - **Gate 4 — Account & Author Check:** Verify that the Git commit author (`user.name`, `user.email`) and active remote/GitHub account match the repository's expected owner (from the remote URL and `AGENTS.md` / `DESIGN-PLAN.md`).
     - If the GitHub CLI (`gh`) is currently on a *different* account, **and** the repo remote URL clearly names an owner that is already authenticated locally in `gh`, automatically switch `gh` to that owner (`gh auth switch --user <owner>`) without modifying global Git config, and note the switch in the final report.
     - If the expected owner is unauthenticated, ambiguous, or the repo's Git commit author (`user.name` / `user.email`) does not match the expected account (or would leak a personal email on a public repo), **stop and tell the user** before committing or pushing.
   - **Gate 5 — Live Auto-Deploy Check:** Check `AGENTS.md`, `DESIGN-PLAN.md`, and repo config for any indication that pushing to the current branch triggers a **live deployment** (website, bot, or server). If pushing deploys live, **commit locally, then stop and ask the user for explicit approval before pushing** (this overrides wrap-up's auto-push).
5. **Stage & Commit Locally**
   - Stage only the intended session files explicitly by path (never blind `git add -A` when untracked files exist).
   - Commit with a clear, descriptive message summarizing the session's changes and handoff update.
   - Verify the commit author (`user.name` and `user.email`) on the new commit before pushing.
6. **Push (Handling New Branches & Clean Remote Drift)**
   - If the current branch has no upstream tracking branch yet (for example, a new feature branch), push with upstream setup (`git push -u origin <branch>`). Otherwise, push to the tracked remote branch.
   - If the push is rejected because the remote has newer commits (`fetch first` / non-fast-forward):
     1. Run `git fetch` to inspect the remote commits and which files they modified.
     2. Compare remote modified files against local unpushed commits' modified files.
     3. **Zero overlapping files:** Rebase local commits cleanly onto the remote branch and push again.
     4. **Any overlapping file or rebase conflict:** Abort any rebase immediately, leave commits local, and **stop and report** both sets of changes to the user.
7. **Verify & Report**
   - Check that the working tree is clean and the local branch matches the remote.
   - Output a short, plain-language wrap-up report:
     - Files updated (`HANDOFF.md`, any decisions logged in `DESIGN-PLAN.md` / `AGENTS.md`, any ideas parked in `INBOX.md`)
     - If code changed: explicit **tested vs. untested** note
     - Commit hash(es), branch, and remote pushed (plus whether a new upstream was set or a clean rebase was performed)
     - Verified commit author identity and whether `gh` active account was switched
     - Any background dev servers/processes to shut down, and—if the session produced a finished human-readable report, summary, or draft—a reminder to copy/save it to the matching **Google Drive** project folder

## 6. Guardrails
- **Explicit override documented:** Because the user explicitly triggers `wrap-up-session`, invoking the skill authorizes committing and pushing on **both private and public repos** *only* after all five safety gates (branch/HEAD, secrets & stray files, public-repo privacy, account/author match, and no live auto-deploy) pass.
- **Stop and ask first before:**
  - Pushing to any branch flagged as **live auto-deploy** (website, bot, or server)—commit locally, then ask before pushing.
  - Committing or pushing in **detached HEAD** state.
  - Committing or pushing if any secret, stray/temp file, or private detail (on a public repo) is detected.
  - Committing or pushing if the expected GitHub account/auth is unauthenticated, ambiguous, or the commit author does not match.
  - Resolving any file overlap or merge/rebase conflict with remote commits.
  - Anything that costs money, creates an account, changes a live server/bot/website, or deletes unrecoverable files.
- **Never:**
  - Trigger automatically without the user asking.
  - Force-push (`git push --force` or `--force-with-lease`).
  - Silently create `HANDOFF.md` in an uninitialized repo.
  - Overwrite or delete another agent's recent `HANDOFF.md` entries without reading first.
  - Run slow test/build suites unprompted during wrap-up (record **tested vs. untested** instead).
  - Modify global rules files (`~/.claude/CLAUDE.md`, `~/.gemini/config/AGENTS.md`) or run global sync scripts.

## 7. Adapters Needed
- **Claude Code:** Set `disable-model-invocation: true` in the Claude Code adapter (`adapters/claude-code/`) so Claude Code enforces "only when asked" mechanically in addition to the `description` text.
- **Codex:** Optional `agents/openai.yaml` adapter if enforcing manual-only invocation in Codex later.
- **Antigravity:** None required (relies on the explicit "only run when asked" rule in `description`).

## 8. Privacy Check
- [x] Nothing personal or project-private in the spec, the skill, or its examples.

## 9. Decisions & Open Questions
### Decided
- **2026-12-12 — Manual trigger only** (from grill): `wrap-up-session` runs only when the user explicitly asks ("wrap up", "end session", "update handoff"); never auto-triggers.
- **2026-12-12 — Docs scope** (from grill): Always update `HANDOFF.md`, and automatically log important dated decisions into `DESIGN-PLAN.md` / `AGENTS.md` when present.
- **2026-12-12 — Uninitialized project behavior** (from grill): If `HANDOFF.md` is missing, stop and tell the user the project isn't initialized yet (do not create it automatically).
- **2026-12-12 — Commit & push authority** (from grill): Invoking `wrap-up-session` authorizes committing and pushing on **both** private and public repos once all safety gates pass. Stop immediately on secrets/privacy issues, conflicts, detached HEAD, live auto-deploy branches, or unauthenticated/mismatched account/author.
- **2026-12-12 — Remote drift handling** (from grill): On push rejection, fetch and inspect first; auto-rebase and push **only** when zero files overlap; stop and show the user if any file overlaps or conflicts.
- **2026-12-12 — `HANDOFF.md` multi-agent format & anti-bloat** (from grill & hygiene review): Always re-read `HANDOFF.md` first, preserve other agents' recent entries, keep four concise sections (`Last Updated`, `Current State`, `Session Log`, `Next Steps`), and trim the Session Log to the **last 5–10** rows (Git history preserves older entries).
- **2026-12-12 — Auto-switch `gh` when remote owner matches** (from grill): When `gh` CLI is active on a different account and the repo's remote URL clearly matches an already-authenticated `gh` account, run `gh auth switch --user <owner>` automatically (without changing global Git config) and report the switch; still stop if the owner is unauthenticated, ambiguous, or the commit author doesn't match.
- **2026-12-12 — Code repos: record tested vs. untested, don't block on tests** (from hygiene review): Keep wrap-up fast by explicitly recording `tested vs. untested` in `HANDOFF.md` rather than running test/build suites during wrap-up.
- **2026-12-12 — Live auto-deploy guard** (from hygiene review): If `AGENTS.md` or repo config indicates pushing to the current branch deploys live (website/bot/server), commit locally and **always** pause to ask before pushing.
- **2026-12-12 — Branch, tidiness, Drive & `INBOX.md` hygiene** (from hygiene review): Support first push of new feature branches (`git push -u`), stop on detached HEAD, flag stray/temp files and open local dev servers, remind about Google Drive when finished human-readable deliverables were produced, and park loose side-ideas in `INBOX.md` when present.

### Open
*(None — spec ready for owner approval before Stage 4: Build.)*

## 10. Pass/Fail Checks
Written **before** building:

1. **Spec validator:** `uvx --from skills-ref agentskills validate ./skills/wrap-up-session` reports zero errors (`SKILL.md` under 500 lines, open-spec frontmatter fields only, no agent-specific tool names).
2. **Two-agent portability:** The exact same `SKILL.md` runs with zero edits in at least **two agents** (Claude Code and Antigravity).
3. **Uninitialized repo guard:** Running "wrap up" in a throwaway folder with no `HANDOFF.md` stops immediately without creating `HANDOFF.md` or committing.
4. **Happy-path end-to-end test:** In a test repo with `HANDOFF.md`, `DESIGN-PLAN.md`, and a session change, running "wrap up" logs a dated decision, preserves an existing Session Log row in `HANDOFF.md`, appends a new row, records `tested vs. untested` when code changed, trims Session Log if over 10 rows, commits with the expected author, pushes to the remote, and leaves `git status` clean.
5. **Secrets / stray files / privacy stop test:** Adding a dummy `.env` file, temp junk file, or personal email in a public-repo diff causes `wrap-up-session` to **stop before committing/pushing** and report the issue.
6. **Live auto-deploy stop test:** In a test repo whose `AGENTS.md` marks `main` as auto-deploying to a live site/bot, `wrap-up-session` commits locally and **stops to ask** before pushing.
7. **Branch & detached HEAD test:** On a new feature branch with no upstream, it pushes with `-u`; in detached HEAD, it stops before committing/pushing.
8. **Clean remote-drift test:** When the remote has a newer commit touching a *different* file, `wrap-up-session` fetches, verifies zero file overlap, rebases cleanly, and pushes.
9. **Conflicting remote-drift test:** When the remote has a newer commit touching the *same* file, `wrap-up-session` stops before pushing and shows the conflict without force-pushing.
10. **Manual-only check:** In a normal coding/planning turn where the user does *not* ask to wrap up, the skill does not activate on its own.

## 11. Pilot Log
| Date | Machine | Tool | Repo commit | Result |
| :--- | :--- | :--- | :--- | :--- |
| | | | | |
