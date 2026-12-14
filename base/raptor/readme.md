# Raptor

Raptor is a Go-implemented Perl 5-shaped subset of Raku designed for LLM-authored programs. It pairs sigils, Raku-style grammars, C-ABI structs, and PodLit literate tooling with runtime-checked `subset` refinement types, `PRE`/`POST`/`INVARIANT` contracts, predicate dispatch, and inline `TEST`/`PROPERTY` blocks across a Go superinstruction VM, a C11 backend, and WebAssembly.

## Implementation notes

- Upstream public repository: [xyzzyapps/raptor](https://github.com/xyzzyapps/raptor).
- `01-hello-world` defines `sub greeting()` with a `POST` contract in `code.rp` and prints the result in `test.rp`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Checking refinement predicates on every assignment catches runtime state drift immediately without requiring an external solver.
- Contracts are dynamic rather than statically proved, there is no JSON diagnostic or LSP server yet, and the README flags early-stage bugs and rough edges.
