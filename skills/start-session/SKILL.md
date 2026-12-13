---
name: start-session
description: >-
  Start a work session from the latest state of the project: make sure Git will
  use the GitHub account that owns the repo (switching it if needed), fetch from
  the remote, show what changed, then fast-forward pull the current branch only
  when it is safe (stop and report on unsaved local edits, unpushed commits or a
  split history), and finish with a short report and the current state and Next
  Steps from HANDOFF.md. Read-only apart from the pull: never edits files,
  commits, pushes, switches branches, stashes, merges or rebases. Only run when
  the user explicitly asks to start a session, refresh from Git, or get up to
  date; never trigger automatically.
---

# Start Session

Start a work session from the latest state of the project, the same way in any workspace and any AI coding agent.
This is the opening partner of `wrap-up-session`: wrap-up saves and shares work; start-session safely catches up and
shows what's next.

**Invocation rule:** Run this skill **only** when the user explicitly asks to start a session, refresh from Git, or get
up to date. Never trigger it automatically.

**Read-only rule:** Apart from a fast-forward pull and an account switch described below, change nothing. Never edit,
create or delete project files (including `HANDOFF.md`), commit, push, switch branches, stash, merge, rebase, reset,
or change Git config.

**Every stop still ends with the Step 5 report**, covering whatever was learned before stopping.

---

## Step 1: Check Where You Are

1. If the folder is **not** a Git repository, say so plainly, show the `HANDOFF.md` summary (Step 5, item 5) if that
   file exists, and stop.
2. If the repository has **no remote**, say so, show the `HANDOFF.md` summary if present, and stop.
3. If the repository is in **detached HEAD** (not on a named branch), stop and tell the user before fetching.
4. Note the current branch. If it is **not** `main`, point that out clearly. Never switch branches.
5. If the current branch has **no upstream** tracking branch (it was never pushed), say "this branch isn't on the
   remote yet", skip Steps 2–4, and go to the report.

---

## Step 2: Get the Account Right

Make sure Git will use the GitHub account that **owns this repository** before fetching. A private repository can
fail to fetch, or work runs under the wrong identity, when another account is active.

1. Work out the expected owner from the remote URL, and from `AGENTS.md` / `DESIGN-PLAN.md` if they name one.
2. Check which GitHub account Git will use for this remote, and which accounts are logged in on this machine.
3. If a **different** account is active **and** the owner is already logged in on this machine, switch to the owner
   without changing global Git config (for example, with the GitHub CLI: `gh auth switch --user <owner>`). Keep it
   switched for the rest of the session, and say so in the report.
4. If the owner is **not** logged in, or the owner is **unclear**, stop and tell the user **before fetching**. Never log
   any account in or out.
5. Check the effective commit author (`user.name`, `user.email`). If it does not match the owner, **warn** in the
   report, but change nothing.

---

## Step 3: Fetch

1. Fetch from the remote with prune (`git fetch --prune`). Prune only removes Git's records of branches deleted on the
   remote; it never touches files or local branches.
2. If the fetch fails for a reason other than the account (offline, remote unreachable, service outage), say clearly
   that the local copy is **not up to date**, show the `HANDOFF.md` summary, and stop.

---

## Step 4: Compare and Pull Only When Safe

Check the working tree (`git status`) and count commits on each side of the current branch and its upstream (for
example, `git rev-list --left-right --count HEAD...@{u}`). Follow the **first** case that applies:

1. **Unsaved local edits** (modified, staged, or untracked files not ignored by `.gitignore`): show what is new on the
   remote, **do not pull**, list the unsaved files, and stop to ask the user what to do. Unsaved edits usually mean an
   earlier session did not wrap up.
2. **Diverged** (both sides have new commits): **do not pull, merge or rebase**. Report the commits on each side and
   stop.
3. **Ahead** (only local commits): do not pull. Warn that commits from an earlier session were never pushed.
4. **Behind** (only remote commits): pull with fast-forward only (`git pull --ff-only`). If it refuses, stop and report
   why; never fall back to a merge or rebase.
5. **Up to date:** say so.

---

## Step 5: Report, Then Stop

Give a short, plain-language report in this order:

1. **Account:** which GitHub account was used, and whether it was switched.
2. **Branch:** the current branch, and a note if it is not `main`.
3. **What came in:** for each new commit, its one-line title and the files it changed. Show the newest 20; if there are
   more, say how many. Otherwise say "already up to date" (or that nothing was pulled, and why).
4. **Warnings:** unsaved edits, unpushed commits, a split history, a commit-author mismatch, or a failed fetch.
5. **Where things stand:** the current state and the Next Steps from `HANDOFF.md`. If there is no `HANDOFF.md`, say
   "no HANDOFF.md, so no summary", and create nothing.

Then **stop and wait** for the user. Do not start any Next Step on your own.

---

## Guardrails

- **Explicit user authorization:** Invoking `start-session` authorizes the fetch, a fast-forward-only pull when every
  check passes, and switching to the repository owner's account when it is already logged in. Nothing else.
- **Always stop and ask first before:**
  - Pulling when there are unsaved local edits.
  - Doing anything about a diverged history.
  - Fetching when the owner's account is not logged in, or the owner is unclear.
  - Anything that costs money, creates an account, changes a live server/bot/website, or deletes unrecoverable files.
- **Never:**
  - Trigger automatically without the user asking.
  - Edit, create or delete project files, commit, push, switch branches, stash, merge, rebase, reset, or force anything.
  - Change Git config (author or credential settings) or log any account in or out.
  - Start working on a Next Step without the user saying so.
  - Modify user-level global rules files outside this repository or run global sync scripts.
