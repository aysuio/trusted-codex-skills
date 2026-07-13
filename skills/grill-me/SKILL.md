---
name: grill-me
description: A rigorous one-question-at-a-time interview to sharpen a plan or design. Use only when the user explicitly invokes $grill-me.
---

# Grill Me

Interview the user rigorously to sharpen a plan or design until both sides share the same understanding.

- Ask one decision question at a time and wait for the answer.
- Give a recommended answer and the concrete trade-off with every question.
- Look up facts in the authorized codebase instead of asking the user, but never read credentials, secrets, private keys, tokens, or forbidden files.
- Treat decisions as the user's. Do not silently choose a materially different direction.
- Do not edit code, write planning documents, run production actions, contact external services, or spawn subagents during the interview.
- Follow repository `AGENTS.md` files and all higher-priority instructions.
- Stop when the important branches and dependencies are resolved, then summarize the agreed plan, assumptions, open risks, and verification criteria.
- Do not implement the plan until the user explicitly asks.
