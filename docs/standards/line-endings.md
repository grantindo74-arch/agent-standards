# Line-endings standard

House standard, part 2. Adopted 2026-12-08. Applies to **every repo, every machine and every agent**.

## The rule
1. **Linux-style line endings (LF) everywhere.** Every repo has a `.gitattributes` file at its root
   (the top folder of the repo) containing:

   ```
   # Line endings: Linux-style (LF) everywhere, on every machine and for every agent.
   * text=auto eol=lf

   # Windows batch files need Windows-style (CRLF) endings to run correctly.
   *.bat text eol=crlf
   *.cmd text eol=crlf
   ```

   In plain words: let git work out which files are text, and always use Linux-style endings for
   them, except Windows batch files.
2. **The repo's file wins.** No per-machine setup is needed: a committed `.gitattributes` overrides
   each machine's `core.autocrlf` setting.
3. **Adding it to an existing repo** (do it on its own, with nothing else uncommitted):
   1. Add the file and run `git add --renormalize .`, which re-saves any stored files that had
      Windows-style endings. Commit with a message like "Add .gitattributes: LF line endings".
   2. Refresh the files on disk so they switch to LF, **only when `git status` shows nothing to commit**:
      `git rm -r -q --cached .` then `git reset -q --hard HEAD`.
   3. Check: `git ls-files --eol` shows `w/lf` for every text file.

## Why: standard vs convention vs our choice
- **Written standard:** `.gitattributes` is git's own way to set per-repo rules
  ([git docs](https://git-scm.com/docs/gitattributes)). GitHub's docs recommend it: when you commit the
  file, it overrides the `core.autocrlf` setting for everyone working on the repo
  ([GitHub Docs](https://docs.github.com/en/get-started/git-basics/configuring-git-to-handle-line-endings)).
- **Convention:** LF everywhere is the usual choice for projects that run on both Windows and Linux.
  Keeping CRLF for `.bat`/`.cmd` files is a common exception, because Windows' command prompt
  expects it.
- **Our choice:** the owner works across Windows computers, Linux servers and cloud agents
  (decision, 2026-12-08). One line-ending style means a file only looks "changed" when its words changed.

## Tested (2026-12-08, ai-hero repo)
With the laptop's `core.autocrlf` still `true`, every text file in the ai-hero repo was checked out as LF
(`git ls-files --eol` → `w/lf`), which confirms the repo rule wins.
