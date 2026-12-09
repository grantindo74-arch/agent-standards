# Inbox

A capture inbox for ideas about `agent-standards`, added from **any** chat or session, including
ones that are busy with other work. It keeps ideas out of `DESIGN-PLAN.md` and `HANDOFF.md` until
they've been reviewed.

## Rules

1. **Add only.** Put new entries at the **bottom**. Never edit or delete another entry, and don't
   change `DESIGN-PLAN.md` or `HANDOFF.md` while adding an idea.
2. **Use the entry format below.** Date, where the idea came from, the idea, and why it might matter.
   A few lines is plenty.
3. **This repo is public.** Keep entries impersonal: no email addresses, tokens or passwords,
   private repo names, machine details, or family or personal details.
4. **Review happens only in a session focused on `agent-standards`, with the owner.** Accepted ideas
   move into `DESIGN-PLAN.md` (section 3b) and their entry is removed. Rejected ideas are just
   removed. Git history keeps a record either way.
5. **If a push is rejected** because someone else added an idea first, pull, put your entry back at
   the bottom, and push again.

## Entry format

```
### YYYY-MM-DD: short title
- **From:** which tool or session (for example Claude Code on the laptop, Claude chat, Antigravity)
- **Idea:** one to three sentences
- **Why it might matter:** one sentence
```

## Ideas

### 2026-12-09: Match file-name capitals even when the owner types lowercase
- **From:** Claude chat (claude.ai)
- **Idea:** The owner often types on a phone, where capitals are awkward. Agents should read file
  names case-insensitively and write them the way the house file-naming standard says: UPPERCASE
  only for root "about this project" files (e.g. a request for "design-plan.md" or "plan-design.md"
  means `DESIGN-PLAN.md`), and lowercase-kebab-case for everything else. Never create a second file
  that differs only in capitals.
- **Why it might matter:** Prevents duplicate files like `HANDOFF.md` / `handoff.md`, which collide on Windows.

### 2026-12-09: An INBOX.md in every repo, plus a central inbox for agent ideas
- **From:** Claude chat (claude.ai). The owner agreed with this direction on 2026-12-09.
- **Idea:** Use inboxes at two levels:
  1. **Every repo gets its own `INBOX.md`** (added to the starter templates) for ideas about *that*
     project, so a session focused on other work can capture them without touching that repo's
     `DESIGN-PLAN.md` or `HANDOFF.md`.
  2. **Ideas about how agents work go straight to this repo's `INBOX.md`**, through one line in the
     global rules (e.g. "ideas about agent standards go to agent-standards/INBOX.md"), so they don't
     get scattered across many repos.
- **Why it might matter:** Ideas get captured wherever they come up, without disturbing focused
  work, and each idea lands in the one place where it will be reviewed.

### 2026-12-09: Incognito chats as a private drafting room
- **From:** Claude chat (claude.ai). The owner agreed with this approach on 2026-12-09.
- **Idea:** Use Claude incognito chats (not saved to history or memory) for raw, sensitive thinking.
  When an idea is worth keeping, have the incognito chat write a ready-to-paste prompt that is
  **already scrubbed** of personal details and **names its destination** (e.g. "add this to the
  bottom of agent-standards/INBOX.md using its entry format"). Paste that prompt into a regular
  session that can reach GitHub (incognito chats can't run code or push). Optionally turn memory
  off in that session from the "+" menu.
- **Why it might matter:** Applies Privacy by Design's data minimization: sensitive context stays out of
  chat history, memory and repos, and only the cleaned-up idea is kept.
