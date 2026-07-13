---
name: handoff
description: Compact the current conversation into a secure handoff document for another agent. Use only when the user explicitly invokes $handoff.
---

Write a compact handoff document so a fresh agent can continue the work. Save it in the operating system's temporary directory, never in the current workspace.

On POSIX systems, create the file with `umask 077` and mode `0600`. Use an equivalent current-user-only ACL on other systems. Report the final path to the user.

Include:

- the current objective and requested outcome;
- completed work and evidence;
- remaining work, blockers, and the next safe action;
- repository path, branch, relevant commit, modified files, and verification status when applicable;
- references to existing specs, plans, ADRs, issues, commits, and diffs instead of duplicating them;
- a "suggested skills" section containing only reviewed skills that are actually available.

Redact credentials, API keys, passwords, tokens, private keys, account identifiers, personally identifiable information, raw production payloads, and credential-bearing environment variables. Never open a forbidden credential file in order to summarize it. Do not include raw logs when a sanitized error code or short excerpt is sufficient.

Do not upload or transmit the handoff. Do not modify project files while producing it.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.
