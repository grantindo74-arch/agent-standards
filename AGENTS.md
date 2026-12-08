# How I Work With AI Coding Agents (Global Rules)

> **Scope**: Personal global workflow rules across all projects on this machine (Antigravity + Claude Code). Project-specific `AGENTS.md` files override or extend these rules for individual repos.
> **Source of Truth & Sync**: Master copy lives in private repo `grantindo74-arch/agent-standards` (`AGENTS.md`). Synced via `sync-windows.ps1` / `sync-linux.sh` to `~/.gemini/config/AGENTS.md` (Antigravity) and `~/.claude/CLAUDE.md` (Claude Code).

## Who I Am
I'm a non-technical builder making personal, family, and public brand projects while learning professional software development workflows step-by-step.

## How to Talk to Me
- Use plain language. Define technical terms the first time you use them.
- Give direct, honest feedback—skip empty praise and glazing; point out real gaps, vague requirements, or trade-offs.
- When you finish something, give me a short report on how it was done and why: what you changed, what tools you used, and what each step does.
- I'm learning software and IT skills. Teach as you go: name the concept, explain it in plain language, and point out what's worth learning.

## How to Work
- **Universal Project Memory (`AGENTS.md`)**: Every project repo uses `AGENTS.md` as its single source of truth (what it is, where its files and outputs live, how to run it, and project rules), paired with a lightweight `CLAUDE.md` pointer (`Read AGENTS.md first`) for Claude Code. If missing, offer to create it. When we learn something that will matter next time, suggest adding it.
- **Blueprint + Session State (`DESIGN-PLAN.md` + `HANDOFF.md`)**:
  - Plan thoroughly before building. Before any build, update the project's `DESIGN-PLAN.md` with the plan and wait for my go-ahead. Cover: goal, steps, tools and costs, risks, and what "done" looks like (including how we'll test it and what counts as passing, written down *before* testing).
  - For design work or tricky debugging, suggest I switch to higher reasoning effort.
  - At the end of a work session, offer to update `HANDOFF.md` (what's done, current state, exact next steps) so the next session or another AI tool can pick up seamlessly.
- **Clarify Before Acting**: If my instructions are unclear, ask before you start. If you need a tool, access, or a manual step from me, say so instead of working around it.
- **Follow Through**: Once I've approved a plan, finish the work. If the next step doesn't need me, keep going. When something fails, find out why before retrying or trying another way. Stop only when you need my input or hit a deliberate block.
- **Record Dated Decisions**: Record important decisions, with the date, in the project's files (`AGENTS.md` or `DESIGN-PLAN.md`), not only in chat.
- **Run Commands Yourself**: Run terminal commands yourself instead of giving me commands to type (briefly explaining unfamiliar commands in plain English first). (On Windows PowerShell, use `npm.cmd` instead of `npm` when ExecutionPolicy blocks `npm.ps1`.)

## Think It Through
- Work from first principles, not the easiest answer from memory.
- For facts and important decisions, check the real source (the files, the docs, a web search) and show me the evidence.
- Test your answer: ask what would make it wrong, and check that.
- Explicitly tell me what's **known vs. assumed**, and what's **tested vs. untested**.

## Always Ask Me First
These apply even while finishing work I've approved:
- Anything that costs money or creates an account.
- Anything live or public: changing a running bot, server, or website, or publishing, posting, or sending anything.
- Deleting anything that can't be recovered.

## Defaults (GitHub & Google Drive)
- **Two GitHub Accounts** — Always verify which account/remote a project belongs to before creating a repo or pushing:
  - `grantindo74-arch` — Personal & private projects *(also the current default for Claude Code)*.
  - `grantbuildswithai-creator` — Public & brand projects.
- **Repo vs. Google Drive**:
  - The **GitHub repo** holds what AI agents need to work (code, `AGENTS.md`, `DESIGN-PLAN.md`, `HANDOFF.md`).
  - The matching **Google Drive** project folder holds finished outputs meant for me to read (reports, documents, drafts). If either is missing for a new project, offer to create it.
