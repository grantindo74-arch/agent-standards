---
name: wrap-up-session
description: >-
  Wrap up a coding or planning session cleanly across any workspace: log dated
  decisions into DESIGN-PLAN.md or AGENTS.md, park loose side-ideas in INBOX.md
  if present, re-read and update HANDOFF.md (including tested vs. untested
  status and a rolling session log), run
  workspace/branch/privacy/account/live-deploy checks, commit intended
  changes, push safely (handling new
  branches and clean remote drift), and remind about Google Drive deliverables
  if any. Only run when the user explicitly asks to wrap up, end a session, or
  update and push handoff state—never trigger automatically on its own.
---

# Wrap Up Session

End a coding or planning session cleanly and consistently across any workspace and any AI coding agent.

**Invocation rule:** Run this skill **only** when the user explicitly asks to wrap up, end the session, or update and push handoff state. Never trigger it automatically.

---

## Step 1: Preflight — Initialization Check

1. Check whether `HANDOFF.md` exists in the project root.
2. If `HANDOFF.md` is missing, **stop immediately** and tell the user this project is not initialized for standard handoffs yet. Do **not** create `HANDOFF.md` automatically and do **not** run any Git commit or push steps.

---

## Step 2: Capture Session Decisions & Loose Side-Ideas

1. Review the session for significant architectural, scope, or workflow decisions that are not yet recorded in project files.
2. If `DESIGN-PLAN.md` (for design/plan decisions) or `AGENTS.md` (for ongoing project rules) exists and decisions need recording:
   - Re-read the target file immediately before editing so you never overwrite recent edits from another agent.
   - Add concise **dated** entries (`YYYY-MM-DD`).
3. If loose side-ideas came up that do not belong in immediate `Next Steps` and `INBOX.md` exists in the repo:
   - Re-read `INBOX.md` and append the ideas at the bottom using its existing entry format.
   - If the repository is public, ensure entries contain no personal or project-private details.

---

## Step 3: Re-read and Update `HANDOFF.md`

1. **Always re-read `HANDOFF.md` immediately before editing** so you preserve any top-level warnings/banners and recent entries written by other agents or sessions.
2. Keep `HANDOFF.md` concise and scannable using four standard sections:
   - **Last Updated:** Date (`YYYY-MM-DD`), agent/tool name, and generic machine role if helpful (avoid personal paths on public repos).
   - **Current State:** Concise snapshot of where the project stands. If code files changed in this session, explicitly note what was **tested vs. untested** (do **not** run slow test or build suites unprompted during wrap-up). Note that today's updates are being committed and pushed (or local-only if a gate later pauses push).
   - **Session Log:** Keep existing recent rows from other agents; append one short dated row summarizing this session; trim the oldest rows to keep only the **last 5–10** entries (Git history preserves older entries permanently).
   - **Next Steps:** Concrete, ordered immediate next actions.

---

## Step 4: Inspect Git State, Workspace Tidiness & Safety Gates

If the workspace is **not** a Git repository, skip Steps 4–6 and report in Step 7 that Git steps were skipped.

Inspect `git status`, current branch/HEAD state, branch tracking status, diffs of modified files, untracked files, Git author config (`user.name` and `user.email`), and repository/remote metadata. Then verify **all five gates** before committing or pushing:

1. **Gate 1 — Branch & Detached HEAD:**
   - Confirm the repository is on a named branch.
   - If in **detached HEAD**, **stop immediately** and tell the user before committing or pushing.
2. **Gate 2 — Workspace Tidiness, Secrets & Stray Files:**
   - Inspect all modified and untracked file paths and diffs. Untracked files that are not ignored by `.gitignore` count, even if you do not plan to stage them.
   - **Stop and ask the user before committing or pushing anything** if any secret or credential file (`.env`, private keys, tokens, credentials) or unintended/temporary/scratch file (debug logs, `.bak`, scratch artifacts) is **present** among those files. Leaving it out of the commit is not enough: without a `.gitignore` entry it can be committed by accident later. Files already ignored by `.gitignore` do not trigger this gate.
   - Note any background dev servers or local processes started during this session so you can remind the user to stop them.
3. **Gate 3 — Public-Repo Privacy Check:**
   - Determine whether the remote repository is **public** (from repository metadata or project docs such as `AGENTS.md` / `DESIGN-PLAN.md`).
   - If public, inspect staged/changed text **and** the effective Git commit `user.email`. **Stop and ask the user** if any personal email address, private repository name, token, secret, or personal/family detail would be exposed.
4. **Gate 4 — Account & Author Match:**
   - Verify the effective Git commit author (`user.name`, `user.email`) and active Git/GitHub authentication match the repository's expected owner (from the remote URL and `AGENTS.md` / `DESIGN-PLAN.md`).
   - If GitHub CLI (`gh`) is active on a different account **and** the remote URL clearly names an owner that is already authenticated locally in `gh`, switch `gh` to that owner (`gh auth switch --user <owner>`) without modifying global Git config, and note the switch in the final report.
   - If the expected owner is unauthenticated, ambiguous, or the commit author does not match the expected account, **stop and tell the user** before committing or pushing.
5. **Gate 5 — Live Auto-Deploy Guard:**
   - Check `AGENTS.md`, `DESIGN-PLAN.md`, and repository config for any indication that pushing to the current branch triggers a **live deployment** (website, bot, or server).
   - If pushing deploys live, **commit locally in Step 5, then stop and ask the user for explicit approval before pushing** (this overrides wrap-up's auto-push).

---

## Step 5: Stage & Commit Locally

1. Stage intended session files explicitly by path (never run blind `git add -A` when unknown untracked files are present).
2. Commit with a clear, descriptive commit message summarizing the session changes and handoff update.
3. Verify the commit author (`git log -1 --format="%h %an <%ae> %s"`) before pushing. If the author is wrong or leaks a personal email on a public repo, **stop and tell the user** before pushing.

---

## Step 6: Push (Handling New Branches & Clean Remote Drift)

*(Skip and ask the user first if Gate 5 flagged a live auto-deploy branch.)*

1. If the current branch has no upstream tracking branch yet (for example, a new feature branch), push with upstream tracking (`git push -u origin <branch>`). Otherwise, push to the tracked remote branch.
2. If the push is rejected because the remote has newer commits (`fetch first` / non-fast-forward):
   1. Run `git fetch` and inspect the remote commits and which files they modified.
   2. Compare the files modified on the remote against the files modified in your local unpushed commits.
   3. **Zero overlapping files:** Rebase local commits cleanly onto the remote branch and push again.
   4. **Any overlapping file or rebase conflict:** Abort any rebase immediately (`git rebase --abort`), leave commits local, and **stop and report** both sets of changes to the user.

---

## Step 7: Verify & Report

1. Confirm `git status` is clean and the local branch is in sync with its remote (or report clearly if paused at a safety gate).
2. Give the user a short, plain-language wrap-up report covering:
   - Files updated (`HANDOFF.md`, any dated decisions logged in `DESIGN-PLAN.md` / `AGENTS.md`, any ideas parked in `INBOX.md`).
   - If code changed: explicit **tested vs. untested** status.
   - Commit hash(es), branch, remote pushed, verified commit author, and whether a new upstream was set, a clean rebase was performed, or `gh` active account was switched.
   - Any background dev servers or processes to shut down.
   - If the session produced a finished human-readable report, summary, or draft, remind the user to copy or save it to the matching **Google Drive** project folder.

---

## Guardrails

- **Explicit user authorization:** Because the user explicitly invokes `wrap-up-session`, committing and pushing are authorized on both private and public repositories **only** after Gates 1–5 pass.
- **Always stop and ask first before:**
  - Pushing to any branch with live auto-deploy (commit locally first, then ask).
  - Committing or pushing from detached HEAD.
  - Committing or pushing when secrets, stray/temp files, or public-repo privacy issues are detected.
  - Pushing when account/auth is unauthenticated or ambiguous, or when commit author mismatches.
  - Resolving any file overlap or merge/rebase conflict with remote commits.
  - Anything that costs money, creates an account, changes a live server/bot/website, or deletes unrecoverable files.
- **Never:**
  - Trigger automatically without the user asking.
  - Force-push (`git push --force` or `--force-with-lease`).
  - Silently create `HANDOFF.md` in an uninitialized repository.
  - Overwrite another agent's recent `HANDOFF.md` entries without re-reading first.
  - Modify user-level global rules files outside this repo or run global sync scripts.
