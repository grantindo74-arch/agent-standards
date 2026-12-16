# Spec: Multi-Account Git & GitHub Workflow Across Devices

> **Status:** Approved — Ready for v1 Rollout (Option C approved 2026-12-08; all 7 open items settled 2026-12-14; deferred to v1 rollout — do not apply to live machines until owner approves rollout)  
> **Created:** 2026-12-08 · **Last updated:** 2026-12-14  
> **Visibility:** Public-safe (no personal emails, tokens, or private repo names)

---

## 1. Problem Statement

Working across **two GitHub accounts** (a **personal** account and a **public brand** account) across **three machines** (Windows Desktop, Windows Laptop, and a DigitalOcean Linux VM) while running multiple AI coding agents (Antigravity, Claude Code) creates recurring friction and risk:

- **Account mix-ups:** Committing or pushing a personal repo under the brand identity (or vice versa).
- **Inconsistent machine setups:** Different defaults and tools across Desktop, Laptop, and Linux VM.
- **Global switch collision:** Changing the active GitHub CLI (`gh`) account in one terminal silently changes it for *every* other open window, AI agent, and background sync job on that machine.
- **Email leakage:** Commits made with personal email addresses expose those addresses permanently in public Git history.

---

## 2. Current State (Known vs. Unknown as of 2026-12-14)

| Machine | Git Auth Method | Git Author Config | Switching Mechanism | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Windows Laptop** | HTTPS via `gh auth git-credential` | Global default switched to brand noreply (2026-12-14); some repos have repo-local overrides (personal noreply) | Custom PowerShell helper (`gh-use.ps1` / `.cmd`) + `start-session`/`wrap-up-session` pilots | **Known** (inspected) |
| **Windows Desktop** | HTTPS via `gh auth git-credential`; no `~/.ssh` yet; Windows OpenSSH installed, `ssh-agent` service `Disabled` | Global default set to brand noreply (2026-12-13); repo-local overrides for personal repos; flat `~/code/` (5 folders, no `personal/`/`brand/` yet) | Manual `gh auth switch` + `start-session`/`wrap-up-session` pilots (no `gh-use`) | **Known** (inspected 2026-12-14) |
| **DigitalOcean Linux VM** | Unknown | Unknown | Unknown (PowerShell `gh-use` does not run on Linux) | **Unknown** (inspect before VM rollout) |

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

### Decided (2026-12-14 — All 7 Open Items Settled by Owner)
1. **Exact folder layout across all machines:**
   - `~/code/personal/` — personal GitHub account repos.
   - `~/code/brand/` — public brand GitHub account repos.
   - `~/code/scratch/` — experiments, throwaway tests, and non-Git folders (**fail-closed**: outside both account folders, so Git refuses to commit unless explicitly configured).
2. **Commit email standard:**
   - Use each account's GitHub **noreply** address (`<id>+<username>@users.noreply.github.com`) for **all** repos (both public and private).
   - Enable GitHub's two email-privacy checkboxes on **both** accounts: *"Keep my email addresses private"* and *"Block command line pushes that expose my email"*.
3. **Role of `gh-use` going forward:**
   - **Retire `gh-use`** once Option C handles Git automatically (never mutate global `git config` again).
   - Replace it with the pan-agent **`github-account-check`** skill (`skills/github-account-check/SKILL.md`), scoped strictly to `gh` CLI account checks/switches.
4. **Repo migration plan (one machine at a time):**
   - Rollout order: **Windows Desktop first → Windows Laptop → DigitalOcean Linux VM**.
   - Per-machine procedure: pause any scheduled pulls first (Laptop/VM); verify `git status` is clean in each repo; move existing clones in place into `~/code/personal/` or `~/code/brand/` (and non-Git/experimental folders to `~/code/scratch/`); flip each remote URL to SSH (`git remote set-url origin git@github.com:<owner>/<repo>.git`); remove stale repo-local `user.name`/`user.email` overrides so `includeIf` is the single source of truth; test `git fetch` over SSH; re-enable scheduled pulls (updated to new paths).
5. **SSH keys, Windows OpenSSH, and key pinning (Items 5 & 6):**
   - Generate **unique Ed25519 keypairs per machine × per account** (`~/.ssh/id_ed25519_personal` and `~/.ssh/id_ed25519_brand` — never copy private keys across machines, so revoking one device on GitHub does not affect the others).
   - On Windows, use `C:/Windows/System32/OpenSSH/ssh.exe` (not Git's bundled `ssh`) and case-insensitive `includeIf "gitdir/i:..."`. On Linux, use `ssh` and `includeIf "gitdir:..."`.
   - Always pin the account's key with `-o IdentitiesOnly=yes` so SSH never tries another account's key from the agent:
     - Windows: `sshCommand = C:/Windows/System32/OpenSSH/ssh.exe -i ~/.ssh/id_ed25519_<account> -o IdentitiesOnly=yes`
     - Linux: `sshCommand = ssh -i ~/.ssh/id_ed25519_<account> -o IdentitiesOnly=yes`
6. **Non-interactive unlock on Windows Desktop & Laptop (Item 7a):**
   - Protect each Windows SSH key with a passphrase and load it **once** into the Windows `ssh-agent` service (set to `Automatic` startup). Windows stores it encrypted under the Windows login and auto-unlocks on login, so AI agents and background jobs never get passphrase prompts.
7. **DigitalOcean Linux VM security boundary (Item 7b):**
   - Give the VM's AI-agent Linux user its own **VM-only** full SSH keypairs for **both** accounts (matching Desktop/Laptop convenience). Accepted trade-off: higher blast radius if the VM agent is compromised, mitigated by VM-only keys that can be revoked individually on GitHub without affecting Desktop or Laptop. Exact Linux non-interactive unlock setup will be finalized during VM inspection (keeping VM-specific details out of this public spec).

### Still Open
*(None — spec is ready for v1 rollout planning when the owner gives the go-ahead. Only pre-rollout prerequisite for the VM is inspecting the VM's current Git/SSH state.)*

---

## 6. Pass/Fail Criteria (Finalized 2026-12-14 for v1 Implementation)

1. **Automatic authorship:** Inside `~/code/personal/<repo>`, `git config user.email` returns the personal noreply email; inside `~/code/brand/<repo>`, it returns the brand noreply email—without running any switcher.
2. **Fail-closed safety:** Inside a test repo outside both folders, `git commit` fails with an identity-not-configured message rather than silently committing under the wrong account.
3. **Concurrent push safety:** Switching `gh auth switch` to Account B does **not** break or redirect `git push` from a repo inside Account A's folder.
4. **Cross-machine parity:** The same rules pass on Windows Desktop, Windows Laptop, and DigitalOcean Linux VM.
5. **Public-repo privacy check:** No personal Gmail addresses or private repo names appear in `agent-standards` or new commit metadata.
6. **Private clone per account:** Cloning a *private* repo of each account into its folder succeeds over SSH, with no `gh auth switch` and no password or passphrase prompt (key preloaded in the agent).
7. **GitHub email-privacy settings:** On both accounts, "Keep my email addresses private" and "Block command line pushes that expose my email" are turned on. *(Account setting changes: the owner makes or approves them.)*

*Sandbox evidence (2026-12-08, Laptop, Git 2.55, throwaway config, not the real one):* criteria 1 and 2 behaved as designed, and the folder's `core.sshCommand` was applied during `git clone`, not only inside an existing repo.
