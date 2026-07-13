# Security Policy

These skills operate under the permissions granted to Codex. Their instructions must therefore be reviewed with the same care as executable code.

## Required guardrails

Every included skill must obey higher-priority system, developer, user, repository, and nested `AGENTS.md` instructions.

- Never read, print, copy, summarize, or transmit credentials, private keys, tokens, secret configuration, or credential-bearing environment variables.
- Never upload source, logs, traces, payloads, handoffs, or artifacts to an external service unless the user explicitly requests that destination.
- Never make production changes, place orders, change remote infrastructure, or contact production endpoints unless the user explicitly authorizes the action.
- Never perform destructive Git or filesystem operations without explicit authorization and a verified recovery path.
- Never spawn subagents merely because a reference suggests it. Subagents require explicit user intent or higher-priority repository instructions.
- Never resolve behavior through an unpinned skill name. Each skill in this repository must be self-contained or vendor its reviewed dependency.
- Never replace tests solely because an architectural guideline calls them shallow. Preserve behavioral coverage and prove replacement coverage first.
- Redact sensitive values from diagnostics and handoffs. Prefer counts, hashes, schemas, and field names over raw payloads.

## Update policy

1. Fetch the proposed upstream commit without changing installed skills.
2. Review the complete diff, including scripts, references, assets, metadata, and transitive skill calls.
3. Reapply local guardrails deliberately; do not resolve conflicts by taking the upstream version wholesale.
4. Run skill validation and `./scripts/verify.sh`.
5. Update `UPSTREAM.md` and regenerate `MANIFEST.sha256` in the same reviewed commit.
6. Install only from a reviewed commit in this repository.

No automated dependency updater or scheduled workflow may modify skill content.

## Reporting

Open a GitHub issue describing the affected skill and behavior. Do not include credentials, private source, raw production logs, or customer data in the report.
