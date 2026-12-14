# Muro

Muro is an explicit affine dependent type theory implemented in Elixir with base calculus theorems mechanized in Agda. Every definition is marked `spec`, `evidence`, or `run`, enforcing a strict separation wall so proofs inspect programs without leaking into emitted Elixir, C, Rust, Zig, Go, or JavaScript output.

## Implementation notes

- Upstream public repository: [murolang/muro](https://github.com/murolang/muro).
- Because Muro books check explicit dependent terms and emit target-language modules rather than acting as a direct stdout script runner, `01-hello-world` provides starter `.muro` definitions checked with `muro check`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Zero implicit arguments, unification, or tactics keep checked books transparent for agents and reviewers.
- Writing every type and proof term explicitly is verbose, and backend emission is validated by tests rather than mechanized compiler-correctness proofs.
