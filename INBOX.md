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

### 2026-12-09: Should every repo have an INBOX.md?
- **From:** Claude chat (claude.ai)
- **Idea:** Make `INBOX.md` part of the starter templates, so every repo has one. Open question:
  should ideas for `agent-standards` that come up in other repos be (a) written straight to this
  repo's `INBOX.md` through a global routing rule ("ideas about how agents work go to
  agent-standards/INBOX.md"), or (b) written to the local repo's `INBOX.md` and collected later?
  Option (a) keeps related ideas in one place; option (b) works offline, but the ideas end up scattered.
- **Why it might matter:** Sessions focused on other work could capture ideas without touching that
  repo's `DESIGN-PLAN.md` or `HANDOFF.md`, and without losing the idea.
