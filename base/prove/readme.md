# Prove

Prove is an intent-first language implemented in Python that compiles to native executables through C with region-based memory management, refinement types, `requires`/`ensures` contracts, functional iteration without loops, and verb-enforced IO (`transforms`, `derives`, `validates`, `matches` for pure functions and `inputs`, `outputs`, `dispatches` for IO).

## Implementation notes

- Upstream site and repository: [prove.botwork.se](https://prove.botwork.se/) and [code.botwork.se/Botwork/prove](https://code.botwork.se/Botwork/prove).
- Prove uses a split license: the language specification and `.prv` source default to the Prove Source License v1.1 (prohibiting LLM training) while the compiler tooling is Apache-2.0. The small original starter files in `01-hello-world` are authored from public documentation for benchmarking metadata.
- This is an emerging 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Enforced intent verbs, refinement types, and mutation-based refutation checks make side effects and edge cases explicit at every function boundary.
- The anti-training source license restricts external LLM workflows, and the self-hosted v2 compiler remains on the roadmap.
