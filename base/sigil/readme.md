# Sigil

Sigil is a statically typed Rust-implemented language built for spec-level human review of agent-authored code. Every function declares `intent`, `requires`, `ensures`, and `effects`, and the checker enforces exact equality between declared and inferred effect sets before executing on its SIR reference evaluator or compiling static Linux x86-64 binaries via Cranelift.

## Implementation notes

- Upstream public repository: [goodnasubi/sigil](https://github.com/goodnasubi/sigil).
- `01-hello-world` defines a pure `greeting` function in `code.sigil` and a `console`-effect entry stub in `test.sigil`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Exact effect equality and explicit `trust` boundaries prevent silent capability drift between reviewed specs and implementations.
- Native compilation currently targets Linux x86-64 and broader library coverage remains in progress.
