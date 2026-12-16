---
name: github-account-check
description: >-
  Check which GitHub CLI (gh) account is active before running gh commands
  (such as gh repo create, gh pr, gh issue, or gh api) or when the user
  explicitly asks to check or switch GitHub accounts. Compares the active gh
  account against the project's expected owner (from the Git remote URL,
  workspace folder convention, and AGENTS.md or DESIGN-PLAN.md), stops and asks
  on any mismatch, conflict, or missing owner, and only runs gh auth switch
  after user approval (or when the user explicitly names the target account to
  switch to). Read-only for Git: never edits git config, commits, pushes, or
  logs accounts in or out; warns read-only if the repo's Git commit author
  looks mismatched or personal.
---

# GitHub Account Check

Make sure the GitHub CLI (`gh`) is using the right GitHub account before running `gh` commands (`gh repo create`,
`gh pr`, `gh issue`, `gh api`, etc.) or whenever the user asks to check or switch GitHub accounts.

**Scope rule (`gh`-only):** This skill manages **only** the active `gh` CLI account. It is strictly read-only for Git:
never edit `git config`, remotes, branches, commits, or project files, and never log any account in or out.

**Trigger rule:** Run this skill **both** when the user explicitly asks to check or switch GitHub accounts **and**
automatically right before running any `gh` CLI command. Do **not** trigger during unrelated coding or planning turns
that do not involve GitHub accounts or `gh` commands.

---

## Step 1: Determine the Mode and Expected Owner

Decide which mode applies:

- **Mode A — Explicit switch request:** The user explicitly asked to switch `gh` to a specific target account (by
  username, or by a label such as "personal" or "brand" whose username is mapped in `AGENTS.md` or `DESIGN-PLAN.md`).
  - If the label is ambiguous or cannot be mapped to a concrete username, stop and ask the user.
- **Mode B — Check or pre-`gh` guard:** Gather every available owner clue in the current workspace:
  1. **Git remote URL:** If inside a Git repository with an `origin` remote pointing to GitHub, extract the owner from
     the URL (`github.com/<owner>/...` or `git@github.com:<owner>/...`).
  2. **Workspace folder convention:** If the path sits under a known account root (such as `.../code/personal/...` or
     `.../code/brand/...`), map that folder to its GitHub username using `AGENTS.md` or `DESIGN-PLAN.md`. Folders
     under `.../code/scratch/...` have **no** default owner.
  3. **Project docs:** Any explicit GitHub owner named in the current project's `AGENTS.md` or `DESIGN-PLAN.md`.

Apply these two stops in Mode B before going further:

1. **Conflict check:** If two or more clues exist and **disagree** (for example, a remote URL owned by one account
   sitting inside another account's folder, or `AGENTS.md` naming a different owner than `origin`), **stop**, report
   the exact conflict, and ask the user which account is intended.
2. **Missing owner check:** If no clue establishes an expected owner (for example, a brand-new folder with no remote
   and no owner in docs, or a folder inside `scratch/`), **stop and ask the user** which account to use. Never guess.

---

## Step 2: Inspect `gh` CLI State (Read-Only)

1. Check that `gh` is installed and inspect logged-in accounts and the active account (`gh auth status`).
2. If `gh` is not installed or no accounts are logged in, stop and report plainly. Never install tools or run
   `gh auth login` / `gh auth logout`.
3. If the expected or target account is **not** logged in on this machine, stop and tell the user which account is
   needed and which accounts are currently logged in. Never log any account in or out.

---

## Step 3: Read-Only Git Author Sanity Check

If the current folder is inside a Git repository:

1. Read the effective commit author (`git config user.name` and `git config user.email`).
2. If `user.email` is missing, does not match the expected/target owner, or looks like a personal email address rather
   than a GitHub `users.noreply.github.com` address, record a **warning** for the report.
3. Change **nothing** in Git config.

If the current folder is **not** a Git repository (for example, a brand-new folder before `git init`), skip this step
cleanly without error.

---

## Step 4: Decide and Act (`gh`-Only)

Follow the first case that applies:

1. **Already matching:** The active `gh` account already matches the expected or target account. Do **not** run
   `gh auth switch`. Go to Step 5.
2. **Mismatch in Mode A (explicit switch request) and target is logged in:** Run `gh auth switch --user <target>`,
   verify the active account with `gh auth status`, and report clearly that it will **stay switched** for the rest of
   the session. Go to Step 5.
3. **Mismatch in Mode B (auto-triggered before a `gh` command, or user asked only to "check"):** **Never switch
   automatically.** Do **not** run `gh auth switch` and do **not** run the pending `gh` command yet. Report the active
   account, the expected owner (and which clue it came from), and any Step 3 warning, then **stop and ask the user**
   for permission to run `gh auth switch --user <expected>` (noting that switching changes the machine-wide `gh`
   default and stays switched for the session). Only switch after the user approves.

---

## Step 5: Report Cleanly

Give a short, plain-language report in this order:

1. **Expected owner:** the expected/target account and which clue(s) it came from (or that the user named it).
2. **Active `gh` account:** which account is active now, and whether it matched, was switched (and stays switched), or
   is awaiting approval to switch.
3. **Warnings:** any clue conflict, missing owner, owner not logged in, or read-only Git commit-author/email warning.
4. **Next step:**
   - If invoked as a standalone check or switch, stop after reporting.
   - If invoked before a `gh` command and the account already matches (or the user approved switching), proceed only if
     the `gh` action itself is already approved — still ask first before creating a repo, posting publicly, or deleting
     anything.

---

## Guardrails

- **Explicit user authorization:**
  - Inspecting `gh auth status`, Git remotes, Git config, and project docs is read-only and always allowed when the
    skill runs.
  - Running `gh auth switch --user <target>` is authorized **only** when the user explicitly named/mapped `<target>` to
    switch to (and it is logged in), **or** after this skill reported a mismatch and the user explicitly approved
    switching.
  - Checking or switching `gh` does **not** authorize creating a repo, opening a public PR/issue, spending money, or
    deleting anything—those still require separate user approval.
- **Always stop and ask first before:**
  - Running `gh auth switch` on any auto-detected mismatch or check-only request.
  - Proceeding when owner clues disagree (folder vs. remote URL vs. docs).
  - Proceeding when no expected owner can be determined (brand-new folder or `scratch/`).
  - Running any `gh` command that creates a repo, posts publicly, costs money, or deletes unrecoverable items.
- **Never:**
  - Auto-switch `gh` during a pre-`gh` guard check or a check-only request.
  - Edit `git config` (`user.name`, `user.email`, credential helpers, or remotes).
  - Run `gh auth login` or `gh auth logout`.
  - Guess an account when clues are missing or conflicting.
  - Edit, create, or delete project files, commit, push, modify global rules files, or run global sync scripts.
