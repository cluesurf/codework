# SwarmX

SwarmX is a statically typed, capability-safe programming language compiled directly to WebAssembly and executed in a fuel-metered `wasmi` sandbox. Every function is pure by default unless it declares `uses [...]`, and `requires`/`ensures` contracts and inline `test` blocks are built into the language.

## Implementation notes

- Upstream public repository: [swarmx-lang/swarmx](https://github.com/swarmx-lang/swarmx).
- Rust compiler toolchain emits validated `.wasm` modules, supports structured `--json` diagnostics (`E001` to `E900`), `swarmx interface` summaries, and `swarmx spec`.
- Dual-licensed under MIT or Apache-2.0.

## Trade-offs

- Single canonical syntax, explicit capabilities, and fuel limits give strong safety guarantees for agent-authored code.
- Early v0.1.0 scope intentionally omits macros, generics, and native binary output outside WebAssembly.
