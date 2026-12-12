# Tool Adapters

`skills/<name>/SKILL.md` files follow the open Agent Skills specification strictly (open-spec frontmatter fields only, plain pan-agent instructions).

When a specific AI coding tool supports an extra tool-only setting (such as Claude Code's `disable-model-invocation: true` for manual-only skills), that setting lives here under `adapters/<tool>/<skill-name>.yaml` instead of inside the shared `SKILL.md`.

During piloting or v1 deployment, the tool's install/deploy step merges its adapter settings into that tool's installed copy of the skill while leaving `skills/<name>/SKILL.md` clean and portable across all agents.
