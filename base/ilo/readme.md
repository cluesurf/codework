# ilo

ilo (named from the Toki Pona word for tool) is a Rust-implemented token-minimal language compiling to a bytecode VM, Cranelift JIT/AOT native binaries, and WebAssembly. Builtins carry fixed short aliases, parameters omit parentheses, `>` introduces return types, `;` separates statements, and a static verifier checks types, effect sets, and capability worlds ahead of execution.

## Implementation notes

- Upstream public repository: [ilo-lang/ilo](https://github.com/ilo-lang/ilo).
- `01-hello-world` includes the `^26.5` version pragma and a compact `greeting` function stub in `code.ilo` plus a starter entry in `test.ilo`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Empirical bug filing from scripted agent sessions targets real model failure modes directly rather than guessing ergonomics in advance.
- Spec context overhead offsets per-program token savings on short sessions, and external adoption and closed-loop benchmarks remain early.
