# Trusted Codex Skills

Audited, pinned copies of selected Codex skills for security-sensitive engineering work.

This repository does not automatically synchronize with upstream. Every upstream update must be reviewed as a normal pull request, pinned to an immutable commit, and recorded in `UPSTREAM.md`.

## Included skills

| Skill | Invocation | Local hardening |
| --- | --- | --- |
| `codebase-design` | Automatic | Advisory by default; no automatic subagents or test deletion |
| `diagnosing-bugs` | Automatic | Secret-safe diagnostics; production and destructive actions require approval |
| `grill-me` | Manual | Self-contained; no unresolved skill dependency |
| `handoff` | Manual | Redacted output with private file permissions |
| `grill-with-docs` | Manual | Self-contained; documentation writes require explicit approval |

Manual-only skills use Codex's `agents/openai.yaml` policy with `allow_implicit_invocation: false`; they remain available through explicit `$skill-name` invocation.

## Verify and install

```bash
./scripts/verify.sh
./scripts/install.sh
```

The installer copies files from this checkout into `${CODEX_HOME:-$HOME/.codex}/skills`. It performs no network requests and refuses to overwrite an existing skill by default.

To replace existing copies, use:

```bash
./scripts/install.sh --replace
```

Existing copies are moved to a timestamped backup directory before replacement.

## Security model

- Treat skill instructions and bundled scripts as executable supply-chain inputs.
- Keep upstream revisions pinned by full commit hash.
- Review every instruction, script, reference, and dependency before updating.
- Never auto-merge upstream changes or install directly from an upstream branch.
- Verify `MANIFEST.sha256` before installation.

See `SECURITY.md` for the enforced policy and `UPSTREAM.md` for provenance.
