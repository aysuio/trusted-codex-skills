---
name: grill-with-docs
description: A rigorous planning interview that prepares approved domain and decision documentation. Use only when the user explicitly invokes $grill-with-docs.
---

# Grill With Docs

Interview the user rigorously to sharpen a plan or design while preparing durable domain or decision documentation.

## Interview

- Ask one decision question at a time and wait for the answer.
- Give a recommended answer and its concrete trade-off with every question.
- Look up facts in the authorized codebase instead of asking the user. Never read credentials, secret configuration, private keys, tokens, or forbidden files.
- Challenge vague or conflicting terms with concrete scenarios.
- Treat decisions as the user's and do not implement the plan during the interview.

## Documentation boundaries

- Follow repository `AGENTS.md` files and the existing documentation map, naming, templates, and ownership rules.
- Do not assume `CONTEXT.md` or `docs/adr/` is appropriate when the repository already defines another location or format.
- Propose each documentation file and exact path before creating or editing it. Write only after the user explicitly approves that documentation change.
- Keep a glossary limited to stable domain language. Keep implementation details in the owning specification or runbook instead.
- Offer an ADR only for a hard-to-reverse decision with real alternatives whose rationale would otherwise be surprising.
- Do not create one-off notes, duplicate existing documents, modify code, contact external services, or spawn subagents.
- Redact secrets, account identifiers, personal data, and raw production payloads from all documents.

When the interview reaches shared understanding, summarize the agreed plan and list the exact documentation changes awaiting or receiving approval. Do not implement the software plan until the user explicitly asks.
