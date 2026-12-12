# Skill Spec: `<name>`

> Copy this file to `specs/skills/<name>.md` after the grill. Pipeline: `DESIGN-PLAN.md`, section 3c.
> **This repo is public:** nothing personal, no private repo names, no emails or tokens.

## 1. Status
- **Status:** grilled *(idea → grilled → spec'd → built → piloting → library, or dropped)*
- **Created:** YYYY-MM-DD · **Last updated:** YYYY-MM-DD

## 2. Problem
What goes wrong or takes too long today, without this skill.

## 3. Trigger (draft `description`)
What the skill does **and** when to use it, in at most 1024 characters. If it should only run when asked, say so here.

> Draft: "..."

## 4. Inputs and Outputs
- **Reads:** files, commands, information it needs.
- **Writes or changes:** files it creates or edits, and anything outside the repo.

## 5. Steps
The outline the `SKILL.md` body will follow, in plain instructions (no single agent's tool names).

1. ...

## 6. Guardrails
- **Asks first before:** anything that costs money, is public or live, or deletes what can't be recovered.
- **Never:** ...

## 7. Adapters Needed
Tool-specific settings (for example, "only run when asked" switches), and which tools need them. "None" is a fine answer.

## 8. Privacy Check
- [ ] Nothing personal or project-private in the spec, the skill, or its examples.

## 9. Decisions & Open Questions
### Decided
- **YYYY-MM-DD — ...** (from the grill)

### Open
1. ...

## 10. Pass/Fail Checks
Written **before** building.

1. `skills-ref validate ./skills/<name>` reports no errors.
2. Works with no edits in at least two agents (name them).
3. ...

## 11. Pilot Log
| Date | Machine | Tool | Repo commit | Result |
| :--- | :--- | :--- | :--- | :--- |
| | | | | |
