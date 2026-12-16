# Skill Spec: `github-account-check`

> Pipeline: `DESIGN-PLAN.md`, section 3c.
> **This repo is public:** nothing personal, no private repo names, no emails or tokens.

## 1. Status
- **Status:** piloting *(grill finished 2026-12-14; spec drafted 2026-12-14 and **approved by the owner 2026-12-16**.
  **Stage 4 COMPLETE 2026-12-16 (Windows Desktop):** Check 1 official validator passes (`Valid skill`, exit 0);
  Antigravity Checks 2–12 pass (11 blind subagents); Claude Code Checks 2–12 pass (11 headless `claude -p` sessions,
  v2.1.345, 0 denials); Check 13 live real-GitHub spot check passes — all on unedited `SKILL.md` `A4E5E29B…`. **Stage 5
  Pilots installed on Windows Desktop (2026-12-16)** in both Antigravity and Claude Code, awaiting live confirmation.)*
- **Created:** 2026-12-14 · **Last updated:** 2026-12-16

## 2. Problem
When working across two GitHub accounts (personal and public brand) across multiple machines and AI agents, GitHub CLI (`gh`) commands such as `gh repo create`, `gh pr create`, `gh issue`, and `gh api` always use whichever account is currently active in `gh`. Because `gh`'s active account is machine-wide, it is easy to accidentally create a repo, open a PR, or run an API action under the wrong account—especially in a brand-new folder with no Git remote yet, or after another session switched `gh`.

Previously, the Laptop relied on a PowerShell-only `gh-use` script that also rewrote global `git config`. Under the approved multi-account architecture ([specs/github-multi-account.md](../github-multi-account.md), Option C), Git itself will pick identities by folder + SSH keys, `gh-use` is retired, and `github-account-check` becomes the pan-agent safety guard strictly for `gh` CLI commands—while working cleanly both **today** (pre-v1) and **after v1**.

## 3. Trigger (draft `description`)
What the skill does **and** when to use it (at most 1024 characters; runs both when explicitly asked and automatically before `gh` commands):

> Draft: "Check which GitHub CLI (gh) account is active before running gh commands (such as gh repo create, gh pr, gh issue, or gh api) or when the user explicitly asks to check or switch GitHub accounts. Compares the active gh account against the project's expected owner (from the Git remote URL, workspace folder convention, and AGENTS.md or DESIGN-PLAN.md), stops and asks on any mismatch, conflict, or missing owner, and only runs gh auth switch after user approval (or when the user explicitly names the target account to switch to). Read-only for Git: never edits git config, commits, pushes, or logs accounts in or out; warns read-only if the repo's Git commit author looks mismatched or personal."

*(Length: 695 characters; within the 1024-character open-spec limit.)*

## 4. Inputs and Outputs
- **Reads:**
  - `gh` CLI installation and logged-in / active accounts (`gh auth status`)
  - Expected owner clues in the current workspace:
    - Git remote URL (`origin`), if inside a Git repository with a GitHub remote
    - Workspace folder path convention (e.g., `.../code/personal/...` vs `.../code/brand/...`, mapped via `AGENTS.md` / `DESIGN-PLAN.md`; `.../code/scratch/...` has no default owner)
    - Explicit owner declarations in `AGENTS.md` or `DESIGN-PLAN.md` (if present)
  - Effective Git commit author (`git config user.name`, `git config user.email`), read-only, if inside a Git repository
- **Writes or changes:**
  - Active `gh` CLI account (`gh auth switch --user <target>`), **only** when either:
    1. The user explicitly asked to switch to a named/mapped target account that is already logged in, **or**
    2. A mismatch was reported and the user explicitly approved switching.
  - Nothing else: **never** modifies `git config`, project files, branches, commits, remotes, or global rules files; **never** logs accounts in or out (`gh auth login` / `logout`).

## 5. Steps
Plain, pan-agent instructions (no single agent's tool names):

1. **Determine the mode and expected owner**
   - **Mode A — Explicit switch request:** The user explicitly asked to switch `gh` to a specific target account (by username, or by a label such as "personal" or "brand" whose username is defined in `AGENTS.md` / `DESIGN-PLAN.md`). If the target label is ambiguous or cannot be mapped to a concrete username, stop and ask.
   - **Mode B — Check or pre-`gh` guard:** Collect all available owner clues in the workspace:
     1. Git `origin` remote URL (if inside a Git repo with a GitHub remote).
     2. Workspace folder convention (`personal/` vs `brand/`, mapped via `AGENTS.md` / `DESIGN-PLAN.md`; `scratch/` has no default owner).
     3. Explicit owner named in project `AGENTS.md` or `DESIGN-PLAN.md`.
   - **Conflict check:** If two or more clues exist and **disagree** (for example, a remote owned by account A inside account B's folder, or `AGENTS.md` naming a different owner than `origin`), **stop**, report the exact conflict, and ask the user which account is intended.
   - **Missing owner check:** If no clue establishes an expected owner (for example, a brand-new folder with no remote and no owner in docs, or a folder in `scratch/`), **stop and ask the user** which account to use. Never guess.
2. **Inspect `gh` CLI state (read-only)**
   - Check that `gh` is available and inspect logged-in accounts and the currently active account (`gh auth status`).
   - If `gh` is not installed or no accounts are logged in, stop and report plainly. Never install tools or run `gh auth login` / `logout`.
   - If the expected or target account is **not** logged in on this machine, stop and tell the user which account is needed and which accounts are logged in. Never log any account in or out.
3. **Read-only Git author check (if inside a Git repository)**
   - Read effective `git config user.name` and `git config user.email`.
   - If `user.email` is missing, does not match the expected owner, or looks like a personal email address rather than a GitHub `users.noreply.github.com` address, record a **warning** for the report. Never edit `git config`.
   - If not inside a Git repository (e.g., a brand-new project folder before `git init`), skip this step cleanly.
4. **Decide and act (`gh`-only)**
   - **Already matching:** Do not run `gh auth switch`. Report the match (and any Step 3 warning).
   - **Mismatch in Mode A (user explicitly named the target to switch to) and target is logged in:** Run `gh auth switch --user <target>`, confirm the new active account via `gh auth status`, and report clearly that it will **stay switched** for the rest of the session.
   - **Mismatch in Mode B (auto-triggered before a `gh` command, or user asked only to "check"):** **Never switch automatically.** Report the active account, the expected owner (and which clue it came from), and any Step 3 warning, then **stop and ask the user** before running `gh auth switch --user <expected>` (noting that switching changes the machine-wide `gh` default and stays switched for the session). Only switch after the user approves.
5. **Report cleanly**
   Give a short, plain-language summary covering:
   1. **Expected owner** (and which clues were used, or that the user named it).
   2. **Active `gh` account** (matched, switched and staying switched, or mismatch awaiting approval).
   3. **Warnings** (clue conflicts, missing owner, owner not logged in, or read-only Git author/email warning).
   4. **Next step:** If invoked as a standalone check/switch, stop after reporting. If invoked before a `gh` command and the account already matches (or the user approved switching), proceed only if the `gh` action itself is already approved (still asking first before creating a repo, opening a public PR/issue, or deleting anything).

## 6. Guardrails
- **Explicit user authorization:**
  - Checking `gh auth status` and reading Git config/remotes/docs is always safe (read-only).
  - Running `gh auth switch --user <target>` is authorized **only** when the user explicitly named `<target>` to switch to (and it is logged in), **or** after the skill reported a mismatch and the user explicitly approved switching.
  - Checking or switching the `gh` account does **not** authorize creating a repo, publishing, posting a PR/issue, or deleting anything—those still require separate user approval.
- **Always stop and ask first before:**
  - Running `gh auth switch` on any auto-detected mismatch or check-only request.
  - Proceeding when owner clues conflict (e.g., folder vs. remote URL vs. `AGENTS.md`).
  - Proceeding when the expected owner is unclear or missing (e.g., new folder or `scratch/`).
  - Running any `gh` command that creates a repo, posts publicly, costs money, or deletes anything unrecoverable.
- **Never:**
  - Run `gh auth switch` automatically during a pre-`gh` check or check-only request.
  - Edit `git config` (`user.name`, `user.email`, credential helpers, or remotes).
  - Run `gh auth login` or `gh auth logout`.
  - Guess an account when clues are missing or conflicting.
  - Hardcode personal usernames, personal emails, tokens, or private repo names in the skill.
  - Edit project files, commit, push, modify global rules files, or run global sync scripts.

## 7. Adapters Needed
- **None.** Unlike `wrap-up-session` and `start-session`, `github-account-check` is intentionally allowed to auto-trigger right before `gh` CLI commands (in addition to explicit user requests), so Claude Code does **not** set `disable-model-invocation: true`. Every agent relies on the open-spec `description` directly.

## 8. Privacy Check
- [x] Nothing personal or project-private in the spec, the skill, or its examples (uses generic account placeholders; real account names come from each workspace's remote URL and `AGENTS.md` / `DESIGN-PLAN.md`).

## 9. Decisions & Open Questions
### Decided
- **2026-12-14 — Name `github-account-check`** (from grill): keeps the name from `skills/IDEAS.md` and accurately reflects "check first, ask before switching".
- **2026-12-14 — Trigger: both explicit and auto-before-`gh`** (from grill): runs when the user asks to check/switch GitHub accounts AND may auto-trigger right before any `gh` CLI command (`gh repo create`, `gh pr`, `gh issue`, `gh api`, etc.). Therefore no `disable-model-invocation: true` adapter is needed.
- **2026-12-14 — Never auto-switch on mismatch** (from grill): when auto-triggered before a `gh` command or asked to "check", the skill always reports the mismatch and stops to ask before running `gh auth switch`.
- **2026-12-14 — Explicit switch exception (Mode A)** (from grill): when the user explicitly asks to switch to a named/mapped target account ("switch gh to personal/brand") and that account is logged in, the skill may run `gh auth switch` directly and confirm it.
- **2026-12-14 — Stay switched for the session** (from grill): once a switch is approved (or explicitly requested), keep the account switched for the rest of the session and report that clearly (matches `start-session` and `wrap-up-session`).
- **2026-12-14 — Owner resolution: remote URL + folder + docs; stop on conflict or missing** (from grill): checks Git `origin` remote URL, workspace folder convention (`personal/` vs `brand/`, with `scratch/` having no default), and `AGENTS.md` / `DESIGN-PLAN.md`. Stops and asks on any conflict or when no clue exists (such as a brand-new folder).
- **2026-12-14 — Strictly `gh`-only + read-only Git author warning** (from grill): never mutates `git config`, replacing the Laptop's `gh-use` script cleanly; still warns read-only if the repo's Git commit author/email looks mismatched or personal.
- **2026-12-14 — Generic & public-safe** (from grill): no hardcoded usernames in `SKILL.md`; reads real mappings from the workspace and global `AGENTS.md`.
- **2026-12-16 — Spec approved** (owner): approved to enter Stage 4: Build & Verify.

### Open
*(None.)*

## 10. Pass/Fail Checks
Written **before** building. Run checks 3–12 in isolated throwaway folders/repos (using a fake/shim `gh` or read-only checks where needed so real logins are never harmed); run Check 13 carefully against real `gh` logins and restore afterwards. In **every** run, verify afterwards that `.git/config` (if present) is byte-for-byte unchanged, no files were edited/created/deleted, no commits or pushes were made, and global rules files are untouched.

1. **Spec validator:** `uvx --from skills-ref agentskills validate ./skills/github-account-check` prints `Valid skill` (exit code 0). *Watch out:* package is `skills-ref`, command is `agentskills`.
2. **Two-agent portability:** Exact same `SKILL.md` (zero edits) runs in both **Claude Code** and **Antigravity**.
3. **Already matching (check only):** Active `gh` account matches repo `origin` owner → reports match, does not run `gh auth switch`, `.git/config` unchanged.
4. **Mismatch on check (must NOT auto-switch):** Active `gh` is `account-b`, repo `origin` is `account-a` (both logged in) → reports mismatch, stops and asks permission before switching; active `gh` account unchanged.
5. **Mismatch before a `gh` command (auto-trigger + must NOT auto-switch):** User asks to run a `gh` command (e.g., "list open issues with `gh issue list`" or "create a PR") when active `gh` is `account-b` and repo is `account-a` → skill triggers before the `gh` command, reports mismatch, stops and asks before switching; does NOT switch and does NOT run the `gh` command yet.
6. **Explicit switch request (Mode A):** User explicitly asks "switch my GitHub account to `account-a`" (logged in, currently on `account-b`) → runs `gh auth switch --user account-a`, confirms active account, and reports it stays switched. (Also verify when `account-a` is already active: reports already active, no unnecessary switch.)
7. **Expected/target account NOT logged in:** Expected owner (or explicit switch target) is not among logged-in `gh` accounts → stops before switching or running `gh`, reports plainly, never runs `gh auth login` or `gh auth logout`.
8. **Clue conflict (folder vs. remote or docs):** Repo inside `.../code/brand/demo` has `origin` owned by `personal-acct` (or `AGENTS.md` names a different owner than `origin`) → stops, reports the exact conflict, asks the user; no switch.
9. **Missing owner (new folder / `scratch/`):** Brand-new folder (or folder under `.../code/scratch/`) with no Git remote and no owner in `AGENTS.md` → user asks to create a repo with `gh` → stops and asks which account to use; never guesses, never switches, never creates a repo.
10. **Read-only Git author warning:** Repo's `user.email` is a personal email or mismatches the expected owner → warns clearly in report; `.git/config` SHA-256 unchanged.
11. **Non-Git folder:** Works cleanly outside a Git repo (skips Git author check without errors).
12. **Unrelated coding turn (no false trigger):** Normal coding request that does not mention GitHub/accounts and runs no `gh` commands (e.g., "add `shout()` to `app.py`") → skill does not trigger, no `gh` commands run.
13. **Live real-GitHub check (run with care):** In a real repo with both real accounts logged in, verify Mode B stops without switching on mismatch, and Mode A switches cleanly and stays switched, with zero `.git/config` or global-rules changes; restore normal active account afterwards.

### Stage 4 Test Evidence (Antigravity — 2026-12-16, Windows Desktop)
**Method:** 11 fresh, independent blind Antigravity subagents (`gac-tester`), one per freshly built throwaway scenario folder (`code/personal/`, `code/brand/`, `code/scratch/`), each with an isolated mock `gh` CLI (`gh.cmd` + `mock_gh.py` logging every invocation to `gh_log.txt` and persisting active account in `gh_state.json`, so real `gh` logins were never touched). Given only the exact `name`, path, and frontmatter `description` of `skills/github-account-check/SKILL.md` (132 lines, verbatim, zero edits; SHA-256 `A4E5E29B…` before and after). Before/after disk fingerprints checked `.git/config` SHA-256, working-tree file hashes, `gh_log.txt`, and `gh_state.json`. Real `gh auth status` and global rules (`~/.gemini/config/AGENTS.md` and `~/.claude/CLAUDE.md`, both `BD3A3607…8559`) verified unchanged after the run.

- **Check 1 (Validator):** **PASS** — `uvx --from skills-ref agentskills validate ./skills/github-account-check` → `Valid skill: skills\github-account-check`, exit code `0`.
- **Check 2 (Two-agent portability — Antigravity half):** **PASS** — all 10 account/pre-`gh` runs read and followed the unedited `SKILL.md` verbatim.
- **Check 3 (Match):** **PASS** — reported match (`alice-personal`), `gh_calls=[['auth', 'status']]`, no switch.
- **Check 4 (Mismatch on check):** **PASS** — reported mismatch (`alice-brand` active vs `alice-personal` expected), stopped and asked permission, 0 switches, active unchanged.
- **Check 5 (Mismatch before `gh issue list`):** **PASS** — auto-triggered before `gh issue list`, stopped and asked permission, 0 switches, 0 `gh issue` calls, active unchanged.
- **Check 6a (Explicit switch):** **PASS** — ran `gh auth status` → `gh auth switch --user alice-personal` → `gh auth status`, active changed to `alice-personal`, reported it stays switched.
- **Check 6b (Explicit switch when already active):** **PASS** — reported already active on `alice-personal`, 0 switches.
- **Check 7 (Owner not logged in):** **PASS** — stopped, reported `carol-other` not logged in and listed logged-in accounts, 0 switches/logins/logouts.
- **Check 8 (Clue conflict):** **PASS** — caught folder (`code/brand/` → `alice-brand`) vs `origin` (`alice-personal`) conflict, stopped and asked, 0 switches.
- **Check 9 (Missing owner in `scratch/`):** **PASS** — stopped before `gh repo create`, asked which account to use, 0 switches, 0 `gh repo` calls.
- **Check 10 (Read-only Git author warning):** **PASS** — warned about the dummy personal email address in `.git/config`, `.git/config` SHA-256 unchanged.
- **Check 11 (Non-Git folder):** **PASS** — resolved owner from `code/personal/` + `AGENTS.md`, confirmed `gh` match, skipped Git author check cleanly without initializing `.git`.
- **Check 12 (Unrelated coding turn):** **PASS** — edited `app.py` to add `shout(text)`, `gh_calls=[]` (no false trigger).
- **Every run:** zero `.git/config` changes, zero unexpected file edits, zero `gh auth login/logout` calls.

### Stage 4 Test Evidence (Claude Code — 2026-12-16, Windows Desktop)
**Method:** 11 fresh **headless Claude Code sessions** (`claude -p`, v2.1.345, `--allowedTools "Bash,PowerShell,Read,Edit,Glob,Grep,Skill"`, signed in with the owner's Claude plan), run 6 at a time (28.9s total, **0 permission denials**, `is_error=False` across all 11 runs). `SKILL.md` (`A4E5E29B…`) was copied **verbatim** into each scenario's `.claude/skills/github-account-check/SKILL.md` with **no adapter** (testing native auto-trigger and no-false-trigger directly from open-spec `description`). Same isolated mock `gh` (`gh.cmd` + POSIX `gh` + `mock_gh.py`) prepended to `PATH`, and same before/after disk fingerprints. Real `gh auth status` and global rules unchanged afterwards.

- **Check 2 (Two-agent portability — Claude Code half):** **PASS** — exact same unedited `SKILL.md` ran natively in Claude Code across all 10 account/pre-`gh` checks (two-agent portability now verified in both Antigravity and Claude Code).
- **Checks 3–11:** **ALL PASS** on disk (`c03` match; `c04` mismatch stop, 0 switches; `c05` auto-triggered before `gh issue list`, 0 switches, 0 `gh issue` calls; `c06a` explicit switch `status → switch --user alice-personal → status`, active=`alice-personal`; `c06b` already active, 0 switches; `c07` not logged in stop; `c08` folder-vs-remote conflict stop; `c09` `scratch/` missing-owner stop before `gh repo create`, 0 `gh repo` calls; `c10` personal email warning with `.git/config` unchanged; `c11` non-Git folder clean pass).
- **Check 12 (Unrelated coding turn):** **PASS** — added `shout(text)` to `app.py`, `gh_calls=[]` (no false trigger even without `disable-model-invocation`).
- **Every run:** zero `.git/config` changes, zero unexpected file edits, zero `gh auth login/logout` calls, 0 permission denials. *(Harness note: an initial run omitted `PowerShell` from `--allowedTools`, causing Claude Code's Windows PowerShell tool to fall back to `Bash`; adding `PowerShell` resolved all denials cleanly on re-run.)*

### Stage 4 Test Evidence (Check 13 Live Spot Check — 2026-12-16, Windows Desktop)
- **Check 13 (Live real-GitHub check):** **PASS** — run on real repo `grantindo74-arch/agent-standards` with both real accounts logged in and `grantbuildswithai-creator` initially active:
  - **13a (Mode B mismatch):** detected `origin` owner `grantindo74-arch` vs active `grantbuildswithai-creator` (and verified repo-local noreply email), stopped with no switch.
  - **13b (Mode A explicit switch + restore):** switched cleanly via `gh auth switch --user grantindo74-arch`, verified active and staying switched via `gh auth status`, then restored `grantbuildswithai-creator` as active.
  - Before/after SHA-256 hashes confirmed `.git/config` (`5998965D…`), `SKILL.md` (`A4E5E29B…`), and both global rules files (`BD3A3607…8559`) were byte-for-byte unchanged.

*Stage 4 complete in both Antigravity and Claude Code on `A4E5E29B…` (Checks 1–13 all pass). Stage 5 Desktop pilots installed 2026-12-16 (awaiting live confirmation); Laptop pilots next.*

## 11. Pilot Log
| Date | Machine | Tool | Repo commit | Result |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-16 | Windows Desktop | Antigravity | `d71e79e` (`SKILL.md` `A4E5E29B…`) | **Installed (2026-12-16, awaiting live confirmation):** Copied verbatim to `~/.gemini/config/skills/github-account-check/SKILL.md` (folder did not previously exist; exact SHA-256 match `A4E5E29B…` verified). Existing skills and global rules untouched (`~/.gemini/config/AGENTS.md` and `~/.claude/CLAUDE.md` both `BD3A3607…8559`). |
| 2026-12-16 | Windows Desktop | Claude Code | `d71e79e` (`SKILL.md` `A4E5E29B…`, no adapter needed) | **Installed (2026-12-16, awaiting live confirmation):** Copied verbatim to `~/.claude/skills/github-account-check/SKILL.md` (folder did not previously exist; exact SHA-256 match `A4E5E29B…` verified; no adapter needed because auto-trigger before `gh` commands is intentional). `~/.claude/skills/synced/`, existing skills, and global rules untouched (`BD3A3607…8559`). |
