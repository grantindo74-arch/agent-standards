# File-naming standard

House standard, part 1. Adopted 2026-12-08. Applies to **every repo and every agent**.

## The rule
1. **Root "about this project" files are UPPERCASE, with a lowercase `.md`.**
   - Industry-standard names (use exactly these): `README.md`, `LICENSE`, `CHANGELOG.md`,
     `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`.
   - Agent standards: `AGENTS.md` (the source of truth), and `CLAUDE.md` (one line: `@AGENTS.md`).
   - House files (no industry name exists, so they follow the same pattern): `DESIGN-PLAN.md`,
     `HANDOFF.md`, `GLOSSARY.md`; in learning repos, also `MISSION.md`, `RESOURCES.md` and `NOTES.md`.
2. **Everything else is lowercase-kebab-case** (lowercase words joined by hyphens): folders and the
   files inside them, e.g. `docs/adr/0001-use-sqlite.md`, `lessons/0002-file-names.html`,
   `scripts/check-repos.sh`. Code files follow their own language's convention.
3. **Skills:** the folder is lowercase-kebab-case and the file is exactly `SKILL.md`, e.g.
   `start-project/SKILL.md`. The Agent Skills spec requires that name.
4. **Multi-word house names use hyphens** (`DESIGN-PLAN.md`). Names fixed by a standard keep their
   own spelling (`CODE_OF_CONDUCT.md`).
5. **Never keep two files whose names differ only in capitals.** Windows treats `HANDOFF.md` and
   `handoff.md` as one file; Linux (the droplet) and GitHub treat them as two.

## Why: known vs convention vs our choice
- **Written standards:**
  - GitHub automatically shows `README` and its "community health" files (`CONTRIBUTING`,
    `SECURITY`, `CODE_OF_CONDUCT`, `SUPPORT`, `FUNDING`).
    [About READMEs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes),
    [Community health files](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/creating-a-default-community-health-file)
  - Keep a Changelog says to name the changelog `CHANGELOG.md`. [keepachangelog.com](https://keepachangelog.com/en/1.1.0/)
  - `AGENTS.md` is an open standard now held by the Linux Foundation's Agentic AI Foundation, and is
    read by Codex, Cursor, Copilot and others. Muse also reads it (confirmed by the owner).
    [agents.md](https://agents.md/), [OpenAI on the AAIF](https://openai.com/index/agentic-ai-foundation/)
  - Agent Skills: every skill needs a `SKILL.md`. The standard was donated to the same foundation.
    [Specification](https://agentskills.io/specification), [Anthropic announcement](https://www.anthropic.com/news/donating-agent-skills-to-the-agentic-ai-foundation)
- **Common convention (widely followed, not written down as a rule):** uppercase for root docs so
  they stand out, and lowercase-kebab-case for everything else. ADR tools, for example, default to
  `doc/adr/0001-....md` ([adr-tools](https://github.com/npryce/adr-tools)).
- **Our choice:** `DESIGN-PLAN.md` and `HANDOFF.md` are house names. No industry-standard name exists for them.

## Renaming on Windows
For a capitals-only rename, the safest way is two steps through a temporary name, because Windows
sees the old and new names as the same file:

```
git mv handoff.md tmp.md
git mv tmp.md HANDOFF.md
```
