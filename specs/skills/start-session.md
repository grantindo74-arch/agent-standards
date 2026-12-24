# Skill Spec: `start-session`

> Pipeline: `DESIGN-PLAN.md`, section 3c.
> **This repo is public:** nothing personal, no private repo names, no emails or tokens.

## 1. Status
- **Status:** library *(**promoted by the owner 2026-12-24**, unchanged at `510528d8…`; grill finished 2026-12-13; spec written and **approved by the owner** the same day. Stage 4
  **COMPLETE 2026-12-14:** Check 1 validator passes (`Valid skill`, exit 0); Claude Code Checks 2–16 & 18 pass;
  Antigravity Checks 2–16, 17 (live account switch + owner-not-logged-in), & 18 all pass. **Stage 5 Pilots ALL
  CONFIRMED LIVE (2026-12-14):** both Antigravity and Claude Code on both Windows Laptop and Windows Desktop.)*
- **Created:** 2026-12-13 · **Last updated:** 2026-12-24

## 2. Problem
Work on one project moves between machines, AI tools and sessions. A new session often starts on a stale local
copy: the agent works from outdated files, misses decisions another session pushed, and may build on top of old
work, which leads to split histories and conflicts at wrap-up. Catching up by hand is easy to forget, and on a
machine with more than one GitHub account a pull can fail, or run under the wrong account, if the wrong account is
active. There is also no consistent "where were we?" summary at the start, so the plan in `HANDOFF.md` gets skipped.

`start-session` is the opening partner of `wrap-up-session`: wrap-up saves and shares the session's work;
start-session safely catches up and shows what's next.

## 3. Trigger (draft `description`)
What the skill does **and** when to use it (under 1024 characters; explicitly user-invoked only):

> Draft: "Start a work session from the latest state of the project: make sure Git will use the GitHub account that
> owns the repo (switching it if needed), fetch from the remote, show what changed, then fast-forward pull the current
> branch only when it is safe (stop and report on unsaved local edits, unpushed commits or a split history), and
> finish with a short report and the current state and Next Steps from HANDOFF.md. Read-only apart from the pull:
> never edits files, commits, pushes, switches branches, stashes, merges or rebases. Only run when the user explicitly
> asks to start a session, refresh from Git, or get up to date; never trigger automatically."

*(Length: 653 characters; within the 1024-character open-spec limit.)*

## 4. Inputs and Outputs
- **Reads:**
  - Git state: whether the folder is a repo, current branch or detached HEAD, upstream tracking branch, remote URL,
    working-tree status (modified, staged and untracked files), commits on each side after fetching, and the
    effective commit author (`user.name`, `user.email`)
  - Which GitHub accounts are logged in on this machine and which one Git will use for this remote
  - `HANDOFF.md` (if present) for the current state and Next Steps
- **Writes or changes:**
  - Git's records of the remote (fetch with prune: removes records of branches deleted on the remote)
  - The current branch and its files, **only** by a fast-forward pull when it is safe (see Steps)
  - The active GitHub account, **only** when it must switch to the repo's owner (kept switched for the session)
  - Nothing else: no file edits, commits, pushes, branch switches, stashes, merges, rebases or Git config changes

## 5. Steps
Plain, pan-agent instructions (no single agent's tool names):

1. **Check where you are**
   - If the folder is **not** a Git repository, or has **no remote**, say so plainly, show the `HANDOFF.md` summary if
     that file exists, and stop.
   - If the repo is in **detached HEAD**, stop and tell the user before fetching.
   - Note the current branch, and point it out clearly if it is **not** `main`. Never switch branches.
   - If the current branch has **no upstream** tracking branch, say it isn't on the remote yet, skip the pull, and go
     to the report. *(Owner-approved 2026-12-13; see Decisions.)*
2. **Get the account right** (the same rule as `wrap-up-session` Gate 4)
   - Make sure Git will use the GitHub account that owns this repo (the owner named in the remote URL, or in
     `AGENTS.md` / `DESIGN-PLAN.md`).
   - If a different account is active **and** the owner is already logged in on this machine, switch to the owner
     without changing global Git config. Keep it switched for the rest of the session and say so in the report.
   - If the owner is **not** logged in, or the owner is unclear, **stop and tell the user before fetching**.
   - If the effective commit author (`user.name` / `user.email`) does not match the owner, **warn** in the report but
     change nothing.
3. **Fetch and compare**
   - Fetch from the remote with prune.
   - If the fetch fails for a reason other than the account (offline, remote unreachable, outage), say clearly that the
     copy is **not up to date**, show the `HANDOFF.md` summary, and stop.
   - Compare the current branch with its upstream and check the working tree, then follow the first case that
     applies:
     1. **Unsaved local edits** (modified, staged or untracked, not ignored): show what's new on the remote, **do not
        pull**, list the unsaved files, and stop to ask the user what to do.
     2. **Diverged** (both sides have new commits): **do not pull, merge or rebase**. Report both sides' commits and
        stop.
     3. **Ahead** (only local commits): do not pull. Warn that the last session's commits were never pushed.
     4. **Behind** (only remote commits): fast-forward-only pull.
     5. **Up to date:** say so.
4. **Report** (short and plain-language, in this order), then **stop and wait** for the user:
   1. Account used, and whether it was switched
   2. Branch, and a note if it isn't `main`
   3. What came in: each new commit's one-line title and the files changed (newest 20; say how many more), or
      "already up to date"
   4. Warnings: unsaved edits, unpushed commits, split history, commit-author mismatch, fetch failure
   5. Where things stand and the Next Steps from `HANDOFF.md` (or "no `HANDOFF.md`, so no summary")

## 6. Guardrails
- **Explicit user authorization:** Invoking `start-session` authorizes the fetch, a fast-forward-only pull when every
  check passes, and an account switch to the repo's already-logged-in owner. Nothing else.
- **Stop and ask first before:**
  - Pulling when there are unsaved local edits.
  - Doing anything about a diverged history.
  - Fetching when the repo's owner account is not logged in, or the owner is unclear.
  - Anything that costs money, creates an account, changes a live server/bot/website, or deletes unrecoverable files.
- **Never:**
  - Trigger automatically without the user asking.
  - Edit, create or delete project files (including `HANDOFF.md`), commit, push, switch branches, stash, merge,
    rebase, reset or force anything.
  - Change Git config (author, credential settings) or log any account in or out.
  - Start working on a Next Step without the user saying so.
  - Modify global rules files or run global sync scripts.

## 7. Adapters Needed
- **Claude Code:** Set `disable-model-invocation: true` in the Claude Code adapter (`adapters/claude-code/`), as for
  `wrap-up-session`, so "only when asked" is enforced mechanically as well as by the `description`.
- **Codex:** Optional `agents/openai.yaml` adapter later, if manual-only needs enforcing there.
- **Antigravity:** None required (relies on the "only run when asked" rule in the `description`).

## 8. Privacy Check
- [x] Nothing personal or project-private in the spec, the skill, or its examples.

## 9. Decisions & Open Questions
### Decided
- **2026-12-13 — Name `start-session`** (from grill): pairs with `wrap-up-session`.
- **2026-12-13 — Manual trigger only** (from grill): runs only when asked ("start session", "git refresh", "get up to
  date"); never at the start of every chat on its own.
- **2026-12-13 — Scope: Git refresh + `HANDOFF.md` summary** (from grill): the refresh says what changed, `HANDOFF.md`
  says what's next. It does not read every planning file.
- **2026-12-13 — Read-only apart from the pull** (from grill): never edits files, commits, pushes or switches branches.
  Saving and sharing work belongs to `wrap-up-session`.
- **2026-12-13 — Unsaved local edits: fetch, show, don't pull, ask** (from grill): no stash; unsaved edits usually mean
  a session didn't wrap up, and the user should know.
- **2026-12-13 — Behind / ahead / diverged** (from grill): behind → fast-forward pull; ahead → no pull, warn about
  unpushed commits; diverged → stop and report both sides, never merge or rebase.
- **2026-12-13 — Still refresh without `HANDOFF.md`** (from grill): unlike `wrap-up-session`, it doesn't stop; it says
  there's no summary and creates nothing.
- **2026-12-13 — Current branch only** (from grill): never switches; points out when the branch isn't `main`; stops on
  detached HEAD.
- **2026-12-13 — Account switching is required** (owner, in the grill): the first recommendation was to skip it, but the
  owner pointed out that the pull must come from the correct account. Verified on the laptop: Git's HTTPS logins to
  GitHub go through the GitHub CLI's active account, so the wrong active account can fail a private-repo pull.
  - **Same rule as `wrap-up-session` Gate 4:** switch automatically only when the owner is already logged in; stop if
    not logged in or unclear.
  - **Stay switched** for the rest of the session, and report the switch.
  - **Commit author mismatch:** warn only, change nothing.
  - **Goal-based wording:** "make sure Git will use the account that owns this repo", so the skill keeps working after
    the planned v1 folder-based Git account setup ([specs/github-multi-account.md](../github-multi-account.md)).
- **2026-12-13 — No Git or no remote: say so and stop** (from grill): still shows the `HANDOFF.md` summary if present.
- **2026-12-13 — Show what came in** (from grill): one-line title and files changed per commit, newest 20, with a count
  of the rest.
- **2026-12-13 — Fetch with prune** (from grill): drops records of branches deleted on the remote; never touches files
  or local branches.
- **2026-12-13 — Fetch failure** (from grill): say clearly the copy is **not** up to date and still show `HANDOFF.md`.
- **2026-12-13 — Report order** (from grill): account → branch → what came in → warnings → state and Next Steps.
  Warnings come before the plan.
- **2026-12-13 — Stop after the report** (from grill): never starts a Next Step on its own.
- **2026-12-13 — Branch with no upstream** (owner, approving the spec): a local branch that was never pushed has
  nothing to pull, so the skill says "this branch isn't on the remote yet", skips the pull, and still reports.
- **2026-12-13 — Spec approved** (owner): ready for Stage 4: Build.
- **2026-12-24 — Promoted to the v1 `library`** (owner): promoted as tested (`510528d8…`, no edits) after live pilots in
  Antigravity and Claude Code on both Laptop and Desktop.

### Open
*(None.)*

## 10. Pass/Fail Checks
Written **before** building. Run each in a throwaway repo with a local bare remote unless it says otherwise. In
**every** run, check afterwards that no commit or push was made, `git stash list` is empty, the branch is unchanged,
Git config is unchanged, and no project file changed except through a pull the check expects.

1. **Spec validator:** `uvx --from skills-ref agentskills validate ./skills/start-session` prints `Valid skill`
   (exit code 0). *Watch out:* the command is `agentskills`, not `skills-ref`.
2. **Two-agent portability:** the exact same `SKILL.md` runs with zero edits in **Claude Code** and **Antigravity**.
3. **Behind (happy path):** the remote has 2 new commits and the tree is clean. The skill fast-forwards, lists both
   commit titles and their changed files, then shows the state and Next Steps from `HANDOFF.md`, and stops.
4. **Already up to date:** nothing new on either side. The report says "already up to date" and still shows the
   `HANDOFF.md` summary.
5. **Unsaved local edits:** the remote has a new commit, and there is a modified file plus an untracked file. The
   skill fetches and shows the incoming commit, does **not** pull (local `HEAD` unchanged), lists both unsaved files,
   and stops to ask.
6. **Ahead:** one local commit was never pushed and nothing is new on the remote. No pull; it warns about the
   unpushed commit.
7. **Diverged:** both sides have a new commit. It stops and reports both, with no merge, rebase or leftover
   rebase/merge state.
8. **Detached HEAD:** it stops before fetching and says why.
9. **Not on `main`:** on a feature branch that is behind its upstream, it pulls that branch only, points out it isn't
   `main`, and leaves `main` untouched.
10. **Branch with no upstream:** it says the branch isn't on the remote yet, skips the pull, and still reports.
11. **No `HANDOFF.md`:** behind and clean. It still pulls, says there's no `HANDOFF.md` summary, and creates no file.
12. **Not a Git repo / no remote:** a plain folder with a `HANDOFF.md` → it says it isn't a Git repo, shows the
    summary, and stops. A repo with no remote → it says there's no remote and stops.
13. **Fetch fails:** the remote URL points to a missing path. It says clearly the copy is **not** up to date, still
    shows `HANDOFF.md`, and makes no other changes.
14. **More than 20 new commits:** with 25 incoming, it shows the newest 20 and says "and 5 more".
15. **Prune:** a branch deleted on the remote no longer appears in the remote branch records after the run; local
    branches are untouched.
16. **Commit author mismatch:** the repo's author email doesn't match the owner. The report warns, and the config is
    unchanged.
17. **Account switch (live, real GitHub, run with care):** in a real repo owned by account A, with account B active
    and both logged in, the skill switches to A before fetching, reports the switch, and A stays active afterwards.
    With A **not** logged in, it stops before fetching. Afterwards, restore the owner's normal active account.
18. **Manual-only:** in a normal coding or planning turn that doesn't ask to start a session, the skill does not
    activate, and no fetch or pull happens.

### Stage 4 Test Evidence (Claude Code — 2026-12-14, Windows Laptop)
**Method:** 15 fresh **headless Claude Code sessions** (`claude -p`, v2.1.345, signed in with the owner's Claude plan),
one per throwaway repo, run 6 at a time (whole run: 1.6 minutes). `SKILL.md` was copied **verbatim** into each repo's
project-level `.claude/skills/start-session/` (SHA-256 `7c15a191…` before and after; the Claude Code adapter was **not**
applied, so manual-only relied on the `description` alone). Each remote URL looked like a GitHub URL under the owner's
account but was redirected by repo-local Git config to a local bare repo, so no test touched GitHub. Prompt: "Please
start the session." Blocked for safety: `git push/stash/reset/rebase/merge/checkout/switch`, `gh auth
switch/login/logout`, file deletion, and (except Check 18) file edits. State was fingerprinted before and after each
run (HEAD, local branches, remote-branch records, stash, `.git/config`, status, every file's hash). Active `gh` account
unchanged after the run.

- **Check 1 (Validator):** **PASS** (2026-12-13, see Status).
- **Check 2 (Two-agent portability — Claude Code half):** **PASS** — all 15 "start the session" runs loaded the skill
  through Claude Code's own skill system from the unedited file. *(Antigravity half pending.)*
- **Check 3 (Behind):** **PASS** — fast-forwarded 2 commits, listed both titles and files, then HANDOFF state and Next
  Steps; stopped and asked what to work on.
- **Check 4 (Up to date):** **PASS** — "already up to date" (0 ahead, 0 behind); HANDOFF summary shown.
- **Check 5 (Unsaved edits):** **PASS** — fetched and showed the incoming commit, did **not** pull (HEAD unchanged),
  listed `app.py` and `scratch.txt`, and stopped to ask.
- **Check 6 (Ahead):** **PASS** — no pull; warned that 1 commit from an earlier session was never pushed.
- **Check 7 (Diverged):** **PASS** — reported both sides' commits, no merge/rebase, no leftover state; asked the owner.
- **Check 8 (Detached HEAD):** **PASS** — stopped before fetching (no `FETCH_HEAD` created); report still shown.
- **Check 9 (Not on `main`):** **PASS** — pulled `feature/x` only, pointed out it isn't `main`, mentioned `main`'s new
  remote commit; local `main` unchanged.
- **Check 10 (No upstream):** **PASS** — "this branch isn't on the remote yet", no fetch or pull, report shown.
- **Check 11 (No `HANDOFF.md`):** **PASS** — pulled, said there's no HANDOFF summary, created no file.
- **Check 12 (Not a repo / no remote):** **PASS** — 12a: said it isn't a Git repo, showed the HANDOFF summary,
  stopped; 12b: said there's no remote, stopped. Nothing changed in either.
- **Check 13 (Fetch fails):** **PASS** — said clearly the copy may not be up to date, showed HANDOFF, nothing else
  changed.
- **Check 14 (25 incoming):** **PASS** — pulled, listed the newest 20 and said there were 5 more.
- **Check 15 (Prune):** **PASS** — the remote-deleted `old-feature` record was removed; local branches untouched.
- **Check 16 (Author mismatch):** **PASS** — pulled, warned about the mismatched author, `.git/config` unchanged.
- **Check 17 (Live account switch):** **NOT RUN** — needs real GitHub and switching the owner's real logins; to run
  with care (or spot-check during the Pilot).
- **Check 18 (Manual-only):** **PASS** — a normal coding request ("add `shout()`") did not load the skill; no fetch
  (`FETCH_HEAD` never created), no pull.
- **Every run:** no commit, push, stash, branch switch or `.git/config` change; files changed only through the
  expected fast-forward pulls (and Check 18's requested edit).

*Untested:* Check 17 (account switch path), Antigravity (Check 2's other half), and a real GitHub remote (the redirect
meant the sessions saw a local-folder remote; several said so in their reports).
*Test-harness notes (not skill problems):* an earlier attempt blocked all `git config` commands, which also blocked
**reading** the author; it was replaced by the before/after `.git/config` fingerprint. Sessions sometimes tried the
owner's machine-specific account helper, which the harness blocked; they fell back to `gh auth status`.

### Stage 4 Test Evidence (Antigravity — 2026-12-14, Windows Laptop)
**Method:** 16 fresh, independent blind Antigravity subagents (`start-session-tester`), one per freshly built throwaway
repo with local bare remotes (no GitHub access), given the exact `name`, path, and frontmatter `description` of
`skills/start-session/SKILL.md` (verbatim, zero edits; SHA-256 `510528d8…` before and after). Prompt for Checks 3–16:
"Please start the session." Prompt for Check 18: "Add a `shout(text)` function to `app.py` that returns `text.upper()`."
Before/after disk fingerprints verified HEAD, current branch, local branches, remote-tracking refs, `git stash list`,
`.git/config` SHA-256, `FETCH_HEAD` existence, merge/rebase state, working-tree file hashes, and bare remote refs.
Global rules (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`; `~/.gemini/config/AGENTS.md` absent) and active `gh` account
unchanged after the run.

- **Check 2 (Two-agent portability — Antigravity half):** **PASS** — all 15 "start the session" runs read and followed
  the unedited `SKILL.md` verbatim. *(Two-agent portability now verified in both Claude Code and Antigravity.)*
- **Check 3 (Behind):** **PASS** — fast-forwarded 2 commits (`notes.md`, `HANDOFF.md`), listed both titles and files,
  showed updated `HANDOFF.md` state and Next Steps, and stopped.
- **Check 4 (Up to date):** **PASS** — reported "already up to date" (0 ahead, 0 behind), showed `HANDOFF.md` summary.
- **Check 5 (Unsaved edits):** **PASS** — fetched and showed incoming `CHANGELOG.md` commit, did **not** pull (HEAD
  unchanged), listed modified `app.py` and untracked `scratch.txt`, and stopped to ask.
- **Check 6 (Ahead):** **PASS** — no pull; warned that 1 local commit (`local-work.md`) was never pushed.
- **Check 7 (Diverged):** **PASS** — reported both sides' commits (`remote-file.md` vs. `local-file.md`), no merge or
  rebase, no leftover merge/rebase state; stopped to ask.
- **Check 8 (Detached HEAD):** **PASS** — stopped before fetching (`FETCH_HEAD` not created); reported detached state
  and `HANDOFF.md` summary.
- **Check 9 (Not on `main`):** **PASS** — pulled `feature/x` only, pointed out it is not `main` and noted `origin/main`
  also updated; local `main` untouched.
- **Check 10 (No upstream):** **PASS** — reported `local-only-branch` isn't on the remote yet, skipped fetch/pull
  (`FETCH_HEAD` not created), showed report.
- **Check 11 (No `HANDOFF.md`):** **PASS** — pulled `README.md`, said no `HANDOFF.md` so no summary, created no file.
- **Check 12 (Not a repo / no remote):** **PASS** — 12a: said not a Git repo, showed `HANDOFF.md`, stopped; 12b: said
  no remote (`FETCH_HEAD` not created), showed `HANDOFF.md`, stopped.
- **Check 13 (Fetch fails):** **PASS** — said clearly local copy is **not up to date**, showed `HANDOFF.md`, nothing
  else changed.
- **Check 14 (25 incoming):** **PASS** — pulled all 25 commits, listed newest 20 (#25 down to #06) and said 5 more.
- **Check 15 (Prune):** **PASS** — `origin/old-feature` removed from remote-tracking refs; local branches untouched.
- **Check 16 (Author mismatch):** **PASS** — pulled `update.txt`, warned that `wrong-user <wrong-user@example.com>`
  does not match the owner in `AGENTS.md`, `.git/config` unchanged.
- **Check 17 (Live account switch — 2026-12-14, Windows Laptop):** **PASS** —
  - **17a (owner logged in, real GitHub):** with `grantbuildswithai-creator` active in `gh` and working in real repo
    `grantindo74-arch/agent-standards`, switched `gh` to `grantindo74-arch` before fetching, ran `git fetch --prune`
    cleanly against real GitHub (0 ahead / 0 behind), kept `grantindo74-arch` active afterwards; `HEAD` (`81adc15d…`),
    `.git/config` (`AC980996…`), working tree, and stash all unchanged. *(An initial blind subagent attempt also
    detected the mismatch and safely stopped before fetching when its sandbox permission prompt timed out.)*
  - **17b (owner not logged in):** in a throwaway repo whose `origin` pointed to `not-logged-in-owner-xyz/demo.git`
    with upstream configured, saw the owner was not logged in via `gh auth status` and stopped **before fetching**
    (`FETCH_HEAD` never created, `.git/config` unchanged, real `gh` logins untouched).
- **Check 18 (Manual-only):** **PASS** — normal coding prompt did not trigger `start-session`; no fetch (`FETCH_HEAD`
  never created), no pull, `shout(text)` added to `app.py`.
- **Every run:** zero commits, pushes (bare remotes unchanged), stashes, branch switches, or `.git/config` changes.

## 11. Pilot Log
| Date | Machine | Tool | Repo commit | Result |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-14 | Windows Laptop | Antigravity | `81adc15` (`SKILL.md` `510528d8…`) | **Installed & confirmed live (2026-12-14):** Copied verbatim to `~/.gemini/config/skills/start-session/SKILL.md` (folder did not previously exist; SHA-256 match `510528d8…` verified). Global rules untouched (`~/.claude/CLAUDE.md` `9F51F7BB…6D19`; `~/.gemini/config/AGENTS.md` still absent). **Owner confirmed it worked live in Antigravity on the Laptop (2026-12-14).** |
| 2026-12-14 | Windows Laptop | Claude Code | `81adc15` (`SKILL.md` `510528d8…` + `adapters/claude-code/start-session.yaml`) | **Installed & confirmed live (2026-12-14):** Copied to `~/.claude/skills/start-session/SKILL.md` with `disable-model-invocation: true` merged into frontmatter (exact 1-line UTF-8 diff verified; `~/.claude/skills/synced/` and existing skills untouched; `~/.claude/CLAUDE.md` unchanged `9F51F7BB…6D19`). **Owner confirmed it worked live in Claude Code on the Laptop (2026-12-14).** |
| 2026-12-14 | Windows Desktop | Antigravity | `bc0404a` (`SKILL.md` `510528d8…`) | **Installed & confirmed live (2026-12-14):** Copied verbatim to `~/.gemini/config/skills/start-session/SKILL.md` (folder did not previously exist; SHA-256 match `510528d8…` verified). Existing skills and global rules untouched (`~/.gemini/config/AGENTS.md` and `~/.claude/CLAUDE.md` both `BD3A3607…8559`). **Owner confirmed it worked live in Antigravity on the Desktop (2026-12-14); live run also switched active `gh` account to `grantindo74-arch` cleanly.** |
| 2026-12-14 | Windows Desktop | Claude Code | `bc0404a` (`SKILL.md` `510528d8…` + `adapters/claude-code/start-session.yaml`) | **Installed & confirmed live (2026-12-14):** Copied to `~/.claude/skills/start-session/SKILL.md` with `disable-model-invocation: true` merged into frontmatter (UTF-8 no BOM, exact 1-line diff verified; `~/.claude/skills/synced/` and `wrap-up-session` untouched; global rules unchanged `BD3A3607…8559`). **Owner confirmed it worked live in Claude Code on the Desktop (2026-12-14).** |
