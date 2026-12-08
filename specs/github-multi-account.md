# Spec: Multi-Account Git & GitHub Workflow Across Devices

> **Status:** Draft — v0 Planning (Option C approved in principle on 2026-12-08; deferred to v1 implementation — do not apply yet)  
> **Created:** 2026-12-08  
> **Visibility:** Public-safe (no personal emails, tokens, or private repo names)

---

## 1. Problem Statement

Working across **two GitHub accounts** (a **personal** account and a **public brand** account) across **three machines** (Windows Desktop, Windows Laptop, and a DigitalOcean Linux VM) while running multiple AI coding agents (Antigravity, Claude Code) creates recurring friction and risk:

- **Account mix-ups:** Committing or pushing a personal repo under the brand identity (or vice versa).
- **Inconsistent machine setups:** Different defaults and tools across Desktop, Laptop, and Linux VM.
- **Global switch collision:** Changing the active GitHub CLI (`gh`) account in one terminal silently changes it for *every* other open window, AI agent, and background sync job on that machine.
- **Email leakage:** Commits made with personal email addresses expose those addresses permanently in public Git history.

---

## 2. Current State (Known vs. Unknown as of 2026-12-08)

| Machine | Git Auth Method | Git Author Config | Switching Mechanism | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Windows Laptop** | HTTPS via `gh auth git-credential` | Global config flipped by `gh-use`; some repos have repo-local overrides (including GitHub noreply email) | Custom PowerShell helper (`gh-use.ps1` / `.cmd`) + Antigravity skill | **Known** (inspected) |
| **Windows Desktop** | HTTPS via `gh auth git-credential` | Global default set to brand account; manual repo-local overrides for personal repos | Manual `gh auth switch` | **Documented** (not directly inspected in this session) |
| **DigitalOcean Linux VM** | Unknown | Unknown | Unknown (PowerShell `gh-use` does not run on Linux) | **Unknown** (needs inspection) |

---

## 3. First Principles: The 3 Separate Layers

Multi-account friction gets confusing because "my GitHub account" is actually **three separate layers** that behave differently:

1. **Commit Authorship (`git config user.name` & `user.email`)**
   - What Git stamps onto every commit locally. Does not talk to GitHub.
   - *Best practice:* Automatic by folder path, using GitHub's `users.noreply.github.com` address for public safety.
2. **Git Transport Auth (`git push`, `git pull`, `git fetch`, `git clone`)**
   - The credentials Git sends to `github.com` when moving code.
   - *Key weakness today:* Routing Git HTTPS credentials through `gh auth git-credential` ties all Git pushes on the machine to `gh`'s single global active account.
3. **GitHub CLI API (`gh repo create`, `gh pr create`, `gh issue ...`)**
   - Commands that call GitHub's API directly (outside `git`).
   - `gh` supports multiple logged-in accounts, with one active default at a time (or per-command override via `GH_TOKEN`).

---

## 4. Candidate Approaches & Trade-Offs

### Option A — Manual Global Switcher (`gh-use` Everywhere)
Port `gh-use` to both PowerShell (Windows) and Bash (Linux) and rely on humans/agents remembering to run `gh-use <profile>` before working.

- **Pros:** Already exists on Laptop; easy to understand; works over HTTPS with no SSH keys.
- **Cons:**
  - **Race condition (shared global state):** Running two AI agents simultaneously on different accounts—or an hourly background `git pull`—breaks because switching `gh` affects the whole machine at once.
  - Relies on memory / prompt discipline every time.
  - Current `gh-use` writes real email addresses into global Git config unless updated.

### Option B — Folder-Based `includeIf` + Per-Account SSH Keys (Recommended for Git)
Organize local repos into two standard root folders on every machine (for example, `~/code/personal/` and `~/code/brand/`), and let Git automatically choose both the commit author and the SSH key based on the folder path.

How it works conceptually in `~/.gitconfig`:
- Top-level `[user]` has **no default name/email** and sets `useConfigOnly = true` (**fail-closed**: if a repo is cloned outside the standard folders, Git refuses to commit until configured, instead of silently using the wrong identity).
- Two conditional blocks using Git's built-in `includeIf "gitdir:..."`:
  - Inside `~/code/personal/` -> loads `~/.gitconfig-personal` (personal noreply email + personal SSH key via `core.sshCommand`).
  - Inside `~/code/brand/` -> loads `~/.gitconfig-brand` (brand noreply email + brand SSH key via `core.sshCommand`).
- **Pros:**
  - Zero switching for `git commit`, `git pull`, and `git push`—ever.
  - Two AI agents can work on personal and brand repos **at the exact same time** with zero interference.
  - Works identically on Windows Desktop, Windows Laptop, and Linux VM.
  - Keeps standard `git@github.com:owner/repo.git` remote URLs (no custom host aliases required).
- **Cons:**
  - One-time setup per machine: generate two SSH keys, add public keys to the two GitHub accounts, and create the `~/.gitconfig-*` files.
  - Existing repos need to live under the chosen folder structure and use SSH remote URLs (easy one-time migration).
  - Does not automatically switch `gh` CLI commands (`gh repo create`, `gh pr create`).

### Option C — Hybrid: Option B for All Git + Lightweight Safety Check for `gh` CLI *(Strongest Candidate)*
Use **Option B** (`includeIf` + SSH keys + noreply emails + fail-closed default) for 100% of `git` operations, and keep a simplified cross-platform `gh` account check/wrapper **only** for `gh` CLI commands (without touching global `git config`).

- **Pros:** Solves the concurrency bug, works across Windows and Linux, removes human/AI memory from daily commits and pushes, and still supports `gh` CLI workflows cleanly.
- **Cons:** Slightly more upfront setup than Option A (one-time per machine).

---

## 5. Dated Decisions & Remaining Open Questions

### Decided (2026-12-08)
- **Approach selected — Option C (Hybrid), deferred to v1:** Use folder-based `includeIf` + per-account SSH keys + fail-closed default for all Git operations, paired with a slim cross-platform `gh`-only helper/check for GitHub CLI commands. Scheduled on [DESIGN-PLAN.md](../DESIGN-PLAN.md) (do not implement yet).
- **DigitalOcean VM scope:** The Linux VM needs access to **both** GitHub accounts (personal and brand), same as Desktop and Laptop.
- **Choose identity by folder, not by repo owner:** Git can also pick the identity from the repo's GitHub owner (`includeIf "hasconfig:remote.*.url:..."`), which would avoid moving repos. The owner prefers the clear folder layout and is fine with migrating existing clones, so the folder-based `gitdir` rule stays.

### Still Open (To Finalize Before v1 Build)
1. **Exact folder layout across all machines:**
   - Confirm folder names (e.g., `~/code/personal/` and `~/code/brand/`), plus where scratch/class repos and shared-laptop workspaces live.
2. **Commit email standard:**
   - Confirm using GitHub's `users.noreply.github.com` email for both accounts so public repos never expose personal Gmail addresses.
3. **Role of `gh-use` going forward:**
   - Retire its `git config` mutation once `includeIf` handles Git, and design a slim cross-platform (`PowerShell` + `Bash`) `gh`-only check/switch helper + portable `SKILL.md`.
4. **Repo migration plan:**
   - Plan how to move existing local clones (Desktop, Laptop, VM) into the new folder layout and switch remotes to SSH without breaking scheduled pulls or active work.
5. **Windows: use the system's OpenSSH, not Git's bundled copy** *(added 2026-12-08)*:
   - Git for Windows ships its own `ssh`, which cannot see the Windows `ssh-agent` service (where passphrase-protected keys are loaded). On Windows, each account's `core.sshCommand` must call `C:/Windows/System32/OpenSSH/ssh.exe`. On Linux the default `ssh` is fine.
   - *Evidence:* on the Laptop, `which ssh` inside Git Bash returns `/usr/bin/ssh` (Git's copy) and no `core.sshCommand` is set today.
6. **Pin each account to its own key with `IdentitiesOnly=yes`** *(added 2026-12-08)*:
   - Without it, SSH offers every key loaded in the agent, and GitHub logs in as whichever account matches first, bringing back the wrong-account bug this spec is meant to fix. Each `core.sshCommand` should look like `<ssh> -i <account key> -o IdentitiesOnly=yes`.
   - *Status:* well-documented SSH behaviour; not yet tested on our machines.
7. **Keys for background jobs and AI agents (non-interactive)** *(added 2026-12-08)*:
   - Scheduled pulls and AI agents can't type a passphrase, so keys must be preloaded into each machine's `ssh-agent` (Windows: the OpenSSH agent service; Linux: decide how the agent starts at login).
   - On the Linux VM the AI agent runs as its own unprivileged Linux user. Decide deliberately which user(s) hold which keys, and whether the agent's user gets push access to both accounts. This is a security choice, not just setup. Keep VM-specific details out of this public spec.

---

## 6. Draft Pass/Fail Criteria (For Future v1 Implementation)

*To be finalized before making any machine changes:*

1. **Automatic authorship:** Inside `~/code/personal/<repo>`, `git config user.email` returns the personal noreply email; inside `~/code/brand/<repo>`, it returns the brand noreply email—without running any switcher.
2. **Fail-closed safety:** Inside a test repo outside both folders, `git commit` fails with an identity-not-configured message rather than silently committing under the wrong account.
3. **Concurrent push safety:** Switching `gh auth switch` to Account B does **not** break or redirect `git push` from a repo inside Account A's folder.
4. **Cross-machine parity:** The same rules pass on Windows Desktop, Windows Laptop, and DigitalOcean Linux VM.
5. **Public-repo privacy check:** No personal Gmail addresses or private repo names appear in `agent-standards` or new commit metadata.
6. **Private clone per account:** Cloning a *private* repo of each account into its folder succeeds over SSH, with no `gh auth switch` and no password or passphrase prompt (key preloaded in the agent).
7. **GitHub email-privacy settings:** On both accounts, "Keep my email addresses private" and "Block command line pushes that expose my email" are turned on. *(Account setting changes: the owner makes or approves them.)*

*Sandbox evidence (2026-12-08, Laptop, Git 2.55, throwaway config, not the real one):* criteria 1 and 2 behaved as designed, and the folder's `core.sshCommand` was applied during `git clone`, not only inside an existing repo.
