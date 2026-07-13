# Upstream Provenance

Source repository: `https://github.com/mattpocock/skills`

Pinned upstream commit: `391a2701dd948f94f56a39f7533f8eea9a859c87`

Commit date: `2026-07-10T14:14:59+01:00`

License: MIT

## Imported paths

- `skills/engineering/codebase-design`
- `skills/engineering/diagnosing-bugs`
- `skills/productivity/grill-me`
- `skills/productivity/handoff`
- `skills/engineering/grill-with-docs`

The initial local installation was verified byte-for-byte against this commit before hardening.

## Local changes

- Added explicit secret, network, production, Git, filesystem, and subagent boundaries.
- Replaced unsupported manual-trigger frontmatter with Codex `agents/openai.yaml` invocation policy.
- Made `grill-me` self-contained instead of calling the unpinned `/grilling` skill.
- Made `grill-with-docs` self-contained instead of calling unpinned `/grilling` and `/domain-modeling` skills.
- Changed design guidance so it cannot independently authorize refactoring, test deletion, or multi-agent work.
- Changed diagnostic guidance to sanitize traces and logs and to protect dirty worktrees.
- Changed handoffs to use private temporary files and stronger redaction rules.

Future upstream commits are not trusted automatically. Each update requires a complete diff review and a new manifest.
