# Staal

Staal is a statically typed programming language by Laurels Ozy Echichinwo built in Rust for AI agent code that interacts with real-world systems. The compiler enforces capability parameters, taint separation between untrusted data and model instructions, statically bounded model budgets, exact decimal money arithmetic, and crash-safe action journals.

## Implementation notes

- Upstream public repository: [laurells/staal](https://github.com/laurells/staal) and site [laurells.github.io/staal/site](https://laurells.github.io/staal/site/).
- Executes via both a reference interpreter and a Cranelift native backend verified for identical results and journals, with Python, Node.js, C, and MCP host bindings.
- Licensed under Apache-2.0 WITH LLVM-exception.

## Trade-offs

- Enforces compile-time and runtime guardrails on payments, network calls, and LLM usage that general-purpose scripting languages leave to convention.
- Still a preview release before 1.0, without Windows support or non-Linux standalone binary builds.
