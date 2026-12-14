# Lumen

Lumen is a Rust-implemented workflow language whose primary source format (`.lm.md`) embeds executable `lumen` code fences directly inside Markdown documents. Functions are declared with `cell`, side effects appear in signatures after `/` with one-shot delimited continuation handlers, tool policies live in `grant` clauses, and `@deterministic` rejects nondeterministic operations at compile time.

## Implementation notes

- Upstream public repository: [alliecatowo/lumen](https://github.com/alliecatowo/lumen).
- `01-hello-world` uses the Markdown-native `.lm.md` format with a pure `greeting` cell in `code.lm.md` and `main` printing `Hello, world!` in `test.lm.md`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- First-class algebraic effects, process kinds (`pipeline`, `machine`, `memory`), and compile-time determinism checks fit orchestrated agent workflows cleanly.
- Runs on a custom LIR register VM and WebAssembly target with early 0.1.x tooling maturity.
