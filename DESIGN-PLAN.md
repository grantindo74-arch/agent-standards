# `agent-standards` — Design Plan

> **Date**: 2026-12-08 *(last updated 2026-12-16)*
> **Owner**: `grantindo74-arch` (Public repo since 2026-12-08)

## 1. Goal
**Now (v0, planning stage):** gather ideas and design agent-agnostic, industry-standard workflow standards
(`AGENTS.md`, `SKILL.md` skills, templates) without touching any machine's live rules. See section 3b.

**At v1 (launch):** keep **one** single source of truth (`AGENTS.md`) for personal global AI coding agent workflow rules synced across **Windows Desktop (`Bpackclover`)**, **Laptop**, and **DigitalOcean Linux VM**, serving both **Antigravity** (`~/.gemini/config/AGENTS.md`) and **Claude Code** (`~/.claude/CLAUDE.md`) without drifting copies.

## 2. Repo Layout
- `AGENTS.md` — Single source of truth for global workflow rules (edit this file only).
- `CLAUDE.md` — Lightweight pointer (`Read AGENTS.md first`).
- `DESIGN-PLAN.md` — Architecture, decisions, v0 idea inbox/roadmap, risks, and pass/fail checks.
- `docs/standards/` — Adopted house standards moved from `ai-hero` ([file-naming.md](docs/standards/file-naming.md), [line-endings.md](docs/standards/line-endings.md)).
- `specs/` — Detailed planning specs for individual workstreams (e.g., [specs/github-multi-account.md](specs/github-multi-account.md)).
- `specs/skills/` — One spec per skill, copied from [specs/skills/_TEMPLATE.md](specs/skills/_TEMPLATE.md) (pipeline: section 3c).
- `skills/` — Skill idea inbox ([skills/IDEAS.md](skills/IDEAS.md)) and built pan-agent skills (`skills/<name>/SKILL.md`).
- `adapters/` — Tool-specific skill settings kept separate from the open-spec `SKILL.md` core (e.g., [adapters/claude-code/wrap-up-session.yaml](adapters/claude-code/wrap-up-session.yaml)).
- `HANDOFF.md` — Current state, session log, and next steps.
- `INBOX.md` — Capture inbox for ideas from any session (add-only; reviewed with the owner).
- `AGENT-BRIEFING.md` — History and collaboration rules written by Antigravity for other agents (2026-12-08).
- `README.md` — Entry point: planning-stage warning, then the v1 sync instructions (on hold).
- `sync-windows.ps1` *(on hold until v1)* — Copies `AGENTS.md` to Windows Antigravity and Claude Code global rule paths and verifies SHA-256 hashes.
- `sync-linux.sh` *(on hold until v1)* — Links (or copies with `--copy`) `AGENTS.md` on Linux/macOS and verifies SHA-256 hashes.
- `.gitignore` & `.gitattributes` — Keep secrets out of Git and preserve Unix LF line endings for `*.sh`.

## 3. Dated Decisions
- **2026-12-08 — Copy-on-sync on Windows vs. Symlinks on Linux**:
  - On Windows, creating symlinks often fails without Administrator privileges or Developer Mode. `sync-windows.ps1` copies `AGENTS.md` into both target paths and verifies byte-for-byte SHA-256 equality.
  - On Linux/DigitalOcean VM (and macOS), `sync-linux.sh` uses `ln -sf` symlinks by default (with an optional `--copy` mode) and verifies SHA-256 hashes.
- ~~**2026-12-08 — Private Repo under `grantindo74-arch`**~~ *(superseded the same day by "Going public", below)*: Personal workflow configuration belongs under `grantindo74-arch` as a private repo, cloned locally at `C:\Users\user\code\agent-standards` with repo-local Git author config (`grantindo74-arch`).

- **2026-12-08 — Planning stage (owner)**: This repo is the planning space for the global rules, worked on by several agents (Antigravity, Claude). It is not live yet. On the laptop (and the droplet and cloud sessions) the live setup is still the separate `claude-global` repo: each machine's `~/.claude/CLAUDE.md` holds a pointer line `@<path>/claude-global/GLOBAL.md` plus machine-only notes, refreshed hourly. Don't run the sync scripts outside the desktop until the switch-over is planned.
- **2026-12-08 — End goal (owner)**: Every device-level Claude file (`~/.claude/CLAUDE.md`) should simply **point to** this repo's `AGENTS.md`, because the standards and repos must be agent-agnostic and several agents must work in them the same way. `AGENTS.md` is the open, cross-tool standard ([agents.md](https://agents.md/)). This makes this repo's `AGENTS.md` the base text for the final rules, with anything newer from `claude-global`'s `GLOBAL.md` merged in.
- **2026-12-08 — Going public (owner, in principle)**: The owner is willing to make this repo public, because cloud sessions have no GitHub login and can only download public files (the reason `claude-global` is public). Own devices can read it while private. **Made public the same day, on the personal account, at the owner's request ("make it public now and we will clean it up later").** Still to do: remove email addresses and private repo names from the files. They remain in the git history, which stays visible unless the history is rebuilt.
- **2026-12-08 — Mission and version stage (owner)**: The mission is to standardize the owner's workflows and project organization in an agent-agnostic, industry-standard, conventional way. This repo is at **version 0 (or -1)**: a place to gather ideas, not a working system. Most planning happens in other repos, informed by two classes the owner is taking on working with AI agents. **Version 1** is the launch: standard `AGENTS.md` files and `SKILL.md` skills rolled out across all the owner's workspaces. Until then, no sync script runs on any machine except the desktop, where it has already run.
- **2026-12-08 — v0 Inbox/Roadmap & 4 Architectural Principles (owner)**: Kept planning in `DESIGN-PLAN.md` (with a v0 Idea Inbox & Roadmap section below) instead of splitting into a separate roadmap file. Agreed on four industry-standard principles for v1: (1) `AGENTS.md` open standard with `@AGENTS.md` in project `CLAUDE.md` files, (2) `SKILL.md` (singular) open Agent Skills standard, (3) **progressive disclosure** (lean `AGENTS.md`, detailed procedures in on-demand `SKILL.md` files), and (4) separating the portable core from tool-specific adapters.
- **2026-12-08 — Multi-Account Git/GitHub Direction (owner)**: Created public-safe spec [specs/github-multi-account.md](specs/github-multi-account.md). Approved **Option C** in principle (folder-based `includeIf` + per-account SSH keys + fail-closed default for Git, plus a slim cross-platform `gh`-only helper for GitHub CLI commands), deferred to v1. Confirmed the DigitalOcean Linux VM needs **both** GitHub accounts (personal and brand).
- **2026-12-08 — Pan-agent skills (owner)**: Skills are written for every agent, not for one tool. The shared
  `SKILL.md` uses only fields from the open Agent Skills spec and no single agent's tool names; anything
  tool-specific goes in an adapter (principle 4). Rule and evidence: v0 Idea Inbox, section 3b.
- **2026-12-08 — Skill pilots allowed before v1 (owner)**: Single, finished skills may be **piloted** (installed into
  one tool's user-level skills folder on one machine) before the v1 launch. This is separate from the "no sync"
  rule, which protects the live global rules files (`~/.claude/CLAUDE.md`, `~/.gemini/config/AGENTS.md`); a pilot
  never touches those. Pipeline and pilot rules: section 3c *(approved by the owner the same day)*.
- **2026-12-13 — Privacy & stale-docs cleanup (owner approved)**: Plan in section 3d. Commits from every clone use
  the account's GitHub noreply email (the Desktop clone was switched the same day). Personal emails and private
  repo names were removed from the files; removing them from Git history stays in Phase 0.5.
- **2026-12-13 — `AGENTS.md` left unchanged until v1 (owner)**: its header still says "private repo", but it is
  the live rules text copied into the Desktop's global rules files. It gets fixed in the one planned v1 rewrite,
  not piecemeal.
- **2026-12-13 — House standards moved from `ai-hero` (owner)**: Moved `docs/standards/` (`file-naming.md` and `line-endings.md`) from `grantbuildswithai-creator/ai-hero` into this repo so `agent-standards` is the single home for house rules while `ai-hero` focuses on teaching.
- **2026-12-13 — `start-session` skill approved (owner)**: The opening partner of `wrap-up-session` (fetch, show
  what's new, fast-forward pull only when safe, switch to the repo owner's account if needed, report `HANDOFF.md`
  Next Steps). Grilled and spec approved the same day; all grill decisions are dated in
  [specs/skills/start-session.md](specs/skills/start-session.md). Claude Code checks passed 2026-12-14.
- **2026-12-14 — Multi-account Git/GitHub spec finalized (owner)**: Settled all 7 open items in
  [specs/github-multi-account.md](specs/github-multi-account.md): folders `~/code/personal/`, `~/code/brand/`, and
  fail-closed `~/code/scratch/`; GitHub noreply email for all repos (public + private) with both GitHub privacy
  checkboxes enabled; retire `gh-use` in favor of pan-agent `github-account-check` skill; migrate in-place one machine
  at a time (Desktop → Laptop → VM); unique Ed25519 keys per machine/account with Windows OpenSSH, `IdentitiesOnly=yes`,
  `gitdir/i:`, and Windows `ssh-agent`; VM AI-agent user gets VM-only full keys for both accounts. Still deferred to
  v1 rollout.
- **2026-12-16 — `github-account-check` skill approved & Stage 4 verified (owner)**: Pan-agent `gh`-only account check
  and explicit switcher (auto-triggers before `gh` commands without auto-switching; explicit switch allowed when user
  names target; no Claude Code adapter needed). Spec approved and Stage 4 Checks 1–13 all passed in both Antigravity
  and Claude Code on `skills/github-account-check/SKILL.md` (`A4E5E29B…`); full evidence in
  [specs/skills/github-account-check.md](specs/skills/github-account-check.md). Ready for Stage 5 Pilot approval.
- **2026-12-24 — `wrap-up-session` and `start-session` promoted to the v1 `library` (owner)**: The first two skills to
  finish the pipeline (section 3c), promoted exactly as tested (`c6b99dab…` and `510528d8…`). `library` means approved
  for the v1 rollout; it installs nothing new. How v1 shares the library across machines is still open (section 3c,
  open question 3), so the existing copies stay in place until then.

### Open questions (from the 2026-12-08 grill, run in Claude Code on the laptop)
1. If public: which account owns it? The owner's rule from the same day says public projects go on the brand account, private on the personal one; `claude-global` is already a public repo on the personal account.
2. Sync design: on Claude machines, add a pointer line to `~/.claude/CLAUDE.md` (the tested `claude-global` pattern, which keeps machine notes) instead of copying over the whole file? For Antigravity, copying into `~/.gemini/config/AGENTS.md` stays (an official Antigravity global-rules location).
3. ~~Project-level `CLAUDE.md`: the import line `@AGENTS.md` (loaded automatically by Claude Code) instead of the request "Read AGENTS.md first"?~~ **Decided (2026-12-08): Yes, `@AGENTS.md` wins.**
4. Cloud sessions: confirm they fetch the rules from a public raw URL, and plan the move from `claude-global`. *(Confirmed 2026-12-08 by reading `claude-global/cloud-hook/.claude/hooks/load-global.sh` — uses `curl` against `raw.githubusercontent.com` when `CLAUDE_CODE_REMOTE=true`.)*
5. ~~Two-account friction: directory-based git config (`includeIf`) vs the laptop's `gh-use` helper.~~ **Decided (2026-12-08): Option C hybrid approved in principle (deferred to v1); see [specs/github-multi-account.md](specs/github-multi-account.md).**

---

## 3b. v0 Idea Inbox & Roadmap to v1

> **Public-Repo Rule:** Keep all notes added here impersonal—no personal email addresses, tokens, private repo names, or family/personal details.

### v0 Idea Inbox *(Notes from AI Agent Classes & Experiments)*
- **Skill ideas now go in [skills/IDEAS.md](skills/IDEAS.md)** (pipeline: section 3c). The Session Wrap-Up idea moved there on 2026-12-08. This inbox keeps class takeaways and rules that apply to all skills.
- **Pan-agent `SKILL.md` rule (owner decision, 2026-12-08):** write skills for every agent, not for Claude Code.
  *Why:* a vetting check of Matt Pocock's skills (AI Hero class) found 31 of 38 use `disable-model-invocation`,
  a Claude Code-only field, and 16 tell the agent to use Claude's "Skill tool". *(Added 2026-12-08)*
  - **Frontmatter: open-spec fields only** ([spec](https://agentskills.io/specification)). Required: `name`
    (1-64 characters; lowercase letters, digits and single hyphens; must match the folder name) and `description`
    (1-1024 characters; what the skill does *and* when to use it). Optional: `license`, `compatibility`,
    `metadata`, `allowed-tools` (experimental). The spec doesn't say what agents do with other fields.
  - **Body: plain instructions, no one agent's tool names.** Write "run this command" or "read this file", not
    "use the Bash tool" or "use the Skill tool". Point to `AGENTS.md`, not `CLAUDE.md`.
  - **Size (spec):** `SKILL.md` under 500 lines; detail in `references/`, code in `scripts/`; file links
    relative and one level deep.
  - **"Only when I ask" skills:** the open spec has no field for this. Say it in the `description` (every
    agent reads that), and set each tool's own switch in its adapter (Claude Code: `disable-model-invocation`;
    Codex: an optional `agents/openai.yaml`, per OpenAI's docs).
  - **Folder:** Codex and Antigravity both read project skills from `.agents/skills/<name>/`
    ([Codex](https://developers.openai.com/codex/skills), [Antigravity](https://antigravity.google/docs/skills));
    Claude Code's docs list `.claude/skills/` ([docs](https://code.claude.com/docs/en/skills)). Open for v1: how
    Claude Code sees the shared `.agents/skills/` folder (link, copy, or plugin).
  - **Borrowing a skill:** check it for agent-specific fields and tool names first; strip them or move them
    to an adapter.
  - **Test:** run the spec's validator (`uvx --from skills-ref agentskills validate ./skills/<name>`,
    [skills-ref](https://github.com/agentskills/agentskills/tree/main/skills-ref)) and try each skill in at
    least two agents before it joins the library. *2026-12-12:* the package is `skills-ref` but its command
    is `agentskills`; `uvx skills-ref validate` fails. Publisher checked: Anthropic (`anthropics/agentskills`).
- *(Drop additional class takeaways, links, and rough ideas here as you learn.)*

### Staged Path to v1
- **Phase 0 — Learn & Collect *(Current)***:
  - [x] Establish planning-only stage (no syncing outside Desktop) and inspect live `claude-global` setup.
  - [x] Lock in the 4 architectural principles (`AGENTS.md` + `@AGENTS.md`, `SKILL.md`, progressive disclosure, core vs. tool adapters).
  - [x] Draft multi-account Git/GitHub spec ([specs/github-multi-account.md](specs/github-multi-account.md)) and approve **Option C** in principle (deferred to v1; VM needs both accounts).
  - [ ] Gather takeaways from the two AI-agent classes into the inbox above.
  - [x] Approve the skill pipeline (section 3c) and set up `skills/IDEAS.md` and the spec template (2026-12-08).
  - [x] Run one skill (`wrap-up-session`, the owner's first pick) through the pipeline end to end as the first pilot. *(Entered Stage 5 Pilot on 2026-12-13 on Desktop + Antigravity; discovery, rollback, and global-rules integrity all verified.)*
- **Phase 0.5 — Finalize Specs & Pre-Launch Cleanup**:
  - [ ] Separate repo-local `AGENTS.md` from distributed global `AGENTS.md` + `skills/` + `templates/` + `adapters/`.
  - [ ] Scrub emails and private repo names from files (and rebuild/clean git history before v1 launch). *Files done 2026-12-13 (section 3d); `AGENTS.md` header and Git history still to do.*
  - [ ] Confirm final GitHub account owner for the public `agent-standards` repo.
  - [ ] Spec the `claude-global` -> `agent-standards` cutover (preserving `~/.claude/CLAUDE.md` machine-only notes, hourly pulls, cloud `SessionStart` hook, web-chat summary, and shared-laptop safety).
  - [ ] Spec project starter templates (`AGENTS.md`, `@AGENTS.md` `CLAUDE.md`, `DESIGN-PLAN.md`, `HANDOFF.md`) and workspace folder conventions.
- **Phase 1.0 — Launch Across All Workspaces**:
  - [ ] Roll out multi-account Git/GitHub **Option C** across Windows Desktop, Windows Laptop, and DigitalOcean VM ([specs/github-multi-account.md](specs/github-multi-account.md)).
  - [ ] Cut over global `AGENTS.md` + portable `SKILL.md` library across Desktop, Laptop, VM, cloud sessions, and web chat, then retire `claude-global`.

---

## 3c. Skill Pipeline: Idea → Grill → Spec → Build → Pilot *(APPROVED by the owner, 2026-12-08)*

> **Set up 2026-12-08:** `skills/IDEAS.md` (idea inbox, with the Session Wrap-Up idea moved from 3b) and
> `specs/skills/_TEMPLATE.md` (spec template). `adapters/` is created only when a skill first needs one.

### Goal
Turn the owner's many skill ideas into tested, pan-agent `SKILL.md` skills through one repeatable path, and let
finished skills be piloted on a real machine before v1, without touching the live global rules.

### Gate 0: Does the skill belong in this repo? (public)
- **Here:** general workflow skills that work in any project (e.g., session wrap-up, handoff writing, spec writing,
  GitHub account check).
- **Not here:** skills tied to one project, real people, family, private businesses or private repos. Those go
  in that project's own repo, in its `.agents/skills/<name>/` folder. Decide this *before* writing the idea down.

### Stages
| # | Stage | Where it lives | What happens | Done when |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Idea** | `skills/IDEAS.md` | One line per idea: what it does, when you'd use it, date added. | It passes Gate 0. |
| 2 | **Grill** | chat (any agent) | The agent questions the owner until the design is clear: triggers, steps, edge cases, what it must never do. | Answers recorded in the spec's Decisions. |
| 3 | **Spec** | `specs/skills/<name>.md` | Written from the grill (template below). Pass/fail checks are written here, *before* building. | Owner approves the spec. |
| 4 | **Build** | `skills/<name>/SKILL.md` (+ `references/`, `scripts/`) | Built to the pan-agent rule (section 3b). Tool-only settings go in `adapters/`, not in `SKILL.md`. | Validator passes; tried in at least two agents; spec's checks pass. |
| 5 | **Pilot** | one tool's user-level skills folder, one machine | Installed by copy and used for real work. Results logged. | Owner decides: promote to the v1 library, revise (back to 3 or 4), or drop. |

Each skill's spec carries a **Status** line: `idea → grilled → spec'd → built → piloting → library`.

### Spec template (`specs/skills/<name>.md`)
1. **Status** and dates.
2. **Problem:** what goes wrong or takes too long today.
3. **Trigger:** draft `description` (what it does *and* when to use it; say "only when asked" here if it should never start on its own).
4. **Inputs and outputs:** what it reads, what it writes or changes.
5. **Steps:** the outline the `SKILL.md` body will follow.
6. **Guardrails:** what it must ask about first (costs, public actions, deletions) and must never do.
7. **Adapters needed:** any tool-specific settings, and for which tools.
8. **Privacy check:** confirms nothing personal ends up in this public repo.
9. **Decisions (dated)** and **Open questions**.
10. **Pass/fail checks:** written before building.
11. **Pilot log:** date, machine, tool, repo commit, result.

### Pilot rules
1. **Only built skills.** A pilot needs a `built` skill (validator passed, spec checks passed).
2. **One machine and one tool at a time**, starting with the Laptop. The DigitalOcean VM is live, so ask the owner before each pilot there.
3. **Copy, don't link**, into the tool's **user-level** skills folder:
   - Claude Code: `~/.claude/skills/<name>/` *(known: this folder already exists on the Laptop)*.
   - Antigravity, Codex: user-level folders **to be verified from each tool's docs** before its first pilot.
4. **Never overwrite.** If a folder with the same name exists, stop and ask; back it up before any replacement.
5. **Never touch the global rules files** (`~/.claude/CLAUDE.md`, `~/.gemini/config/AGENTS.md`) or run the sync scripts.
6. **Log every pilot** in the skill's spec (pilot log) and in `HANDOFF.md`.
7. **Rollback:** delete the copied folder. A new session in that tool should no longer list the skill.

### Planned repo additions *(created only on approval)*
- `skills/IDEAS.md`: the skill idea inbox (replaces skill entries in the 3b inbox; class takeaways stay in 3b).
- `skills/<name>/`: built skills.
- `specs/skills/`: one spec per skill.
- `adapters/<tool>/`: tool-specific settings for skills that need them (empty until needed).

### Pass/fail checks for the pipeline itself
1. **End to end:** one skill (first candidate: `wrap-up-session`) goes from idea to pilot, with its spec, grill decisions and pilot log filled in.
2. **Validator:** `uvx --from skills-ref agentskills validate ./skills/<name>` reports no errors (package `skills-ref`, command `agentskills`).
3. **Two agents:** the same `SKILL.md` works in at least two agents (e.g., Claude Code and Antigravity) with no edits.
4. **Rollback works:** after deleting the pilot copy, a new session no longer lists the skill.
5. **Global rules untouched:** `~/.claude/CLAUDE.md` and `~/.gemini/config/AGENTS.md` are byte-for-byte the same before and after the pilot (compare SHA-256 hashes).
6. **Privacy:** nothing personal or project-private appears in `skills/`, `specs/skills/` or the commit metadata.

### Open questions
1. ~~Which agents can run `skills-ref` (it needs Python)? Install it where, and is a one-time install OK?~~
   **Answered 2026-12-12 (Laptop) & 2026-12-13 (Desktop):** no install needed. Any agent with a shell, Python and `uv` can run
   `uvx --from skills-ref agentskills validate ./skills/<name>`; `uvx` uses a throwaway environment.
   Verified passing on Laptop (2026-12-12) and Desktop (2026-12-13); still to check on the VM.
2. User-level skill folders for Antigravity and Codex (to verify from their docs):
   - **Antigravity (verified 2026-12-13 from built-in customization guide):** `~/.gemini/config/skills/<name>/SKILL.md` (workspace skills: `.agents/skills/<name>/SKILL.md`).
   - **Codex:** still to verify from OpenAI's docs.
3. How the v1 launch will turn piloted copies into the shared library (link, copy, or plugin), alongside the existing open question on how Claude Code reads `.agents/skills/`.

---

## 3d. Cleanup Plan: privacy + stale docs *(drafted 2026-12-13, Claude Code on the Desktop — APPROVED by the owner and done the same day)*

### Goal
Stop new personal details from reaching this public repo, remove the ones already in its files, and make the
docs agree with the planning-stage decisions so no agent follows outdated instructions.

### Findings (checked 2026-12-13 on the Desktop)
1. The Desktop clone's repo-local Git email is a personal address; the Laptop already commits with the account's
   GitHub noreply address. The only 2 commits carrying a personal email are the Desktop's two (`d6fa915`, `05b2a22`).
2. `AGENT-BRIEFING.md` contains both personal email addresses (section 3) and the names of other, private repos
   (section 2).
3. `README.md` still tells readers to run the sync scripts, which the 2026-12-08 planning-stage decision put on hold.
4. This file still calls the repo private (header, section 3 decision, section 6 check #1, which would now fail),
   and sections 1, 2, 5 and 6 describe the original sync-first plan instead of the v0 planning stage.

### Steps
1. **Desktop Git email:** set this clone's repo-local `user.email` to the account's GitHub noreply address
   (local setting only; nothing on GitHub changes).
2. **`AGENT-BRIEFING.md`:** replace the email addresses with neutral wording ("a personal address" /
   "the noreply address"), replace private repo names with "several private project repos", update the stale
   "(Private)" label, and mark "Verify Claude Code auto-loading" done (tested 2026-12-13 on the Desktop).
3. **`README.md`:** add the planning-stage warning at the top and mark the sync steps "on hold until v1".
4. **`DESIGN-PLAN.md`:** header to "Public"; mark the 2026-12-08 "Private Repo" decision as superseded (kept,
   not deleted, so the history stays readable); add `INBOX.md` and `AGENT-BRIEFING.md` to section 2; update
   section 5 (stale-machines risk) and section 6 (check #1 expects `PUBLIC`; sync checks marked "v1"); tick
   the email/repo-name scrub in Phase 0.5 as done *for files* (history still open).
5. **`HANDOFF.md`:** add a session-log row and the Desktop's current status.
6. **Commit locally**, then **ask the owner before pushing** (pushing to a public repo is publishing).

### Out of scope
- **Rewriting Git history** to remove the two old commits' email: stays in Phase 0.5 (before v1). It needs a
  force-push and cannot reach copies already downloaded.
- **`AGENTS.md`**: its header also says "private repo", but it is the live rules text, copied into this Desktop's
  global rules files. Changing it means re-running the sync here. See open question 1.
- Machine names and `C:\Users\user\...` paths (low risk; generic Windows paths).

### Tools & costs
Git, `gh` (read-only check), a text editor — **$0**. No accounts, no live systems touched.

### Risks
- **Wrong noreply address** → commits attributed to nobody. Mitigation: copy it from the Laptop's existing commits
  (already public in this repo's history) and confirm with `git log -1 --format=%ae` before pushing.
- **Editing another agent's history notes** in `AGENT-BRIEFING.md`. Mitigation: change only the private details
  and stale labels; keep the timeline as written.

### Pass/fail checks *(written before doing the work)*
1. `git config user.email` in this clone returns the noreply address.
2. `git grep -E '@(gmail|outlook|yahoo)\.com'` on the new commit finds nothing.
3. `git grep` for the private repo names found on 2026-12-13 finds nothing.
4. `README.md` opens with the planning-stage warning; its sync steps are marked on hold.
5. `DESIGN-PLAN.md` contains no "(Private)" label outside the superseded decision; check #1 says `PUBLIC`, and
   `gh repo view grantindo74-arch/agent-standards --json visibility` returns `PUBLIC`.
6. The global rules files (`~/.claude/CLAUDE.md`, `~/.gemini/config/AGENTS.md`) keep SHA-256 `BD3A3607…8559`
   (untouched).
7. The new commit's author email (`git log -1 --format=%ae`) is the noreply address.
8. Nothing is pushed until the owner says yes.

### Open questions
1. ~~Fix the "private repo" line in `AGENTS.md` now (and re-run `sync-windows.ps1` on the Desktop only), or leave
   it for v1?~~ **Decided 2026-12-13 (owner): leave it for v1.**

## 4. Tools & Costs
- Git, GitHub CLI (`gh`), PowerShell (`sync-windows.ps1`), Bash (`sync-linux.sh`) — **\$0**.

## 5. Risks & Mitigations
- **GitHub account mix-up**: Check `gh auth status` before creating or pushing (`grantindo74-arch` owns this repo, while public/brand repos use `grantbuildswithai-creator`).
- **Stale clones**: several agents on several machines push here. Run `git fetch` and `git status` at the start of
  every session; a Desktop clone was found 11 commits behind on 2026-12-13. (At v1, also re-run the local sync script.)
- **Secrets exposure**: Never store API keys, tokens, passwords, or `.env` files in this repo.
- **Personal data in a public repo**: no personal emails, private repo names, or family/personal details in files or
  commit metadata. Every clone commits with the account's GitHub noreply email (`git config user.email`).

## 6. What "Done" Looks Like (Pass/Fail Checks)
1. `gh repo view grantindo74-arch/agent-standards --json name,visibility,url` confirms the repo exists and `visibility` is `PUBLIC` *(updated 2026-12-13; the repo was made public on 2026-12-08)*.

*Checks 2–4 apply at the v1 launch (sync is on hold until then):*

2. Running `sync-windows.ps1` updates `C:\Users\user\.gemini\config\AGENTS.md` and `C:\Users\user\.claude\CLAUDE.md` with matching SHA-256 hashes against `AGENTS.md`.
3. Opening a new Antigravity chat loads the updated global rules automatically.
4. `sync-linux.sh` has LF-only line endings (`0` `\r` bytes), no secrets are present, and `git status` is clean.
