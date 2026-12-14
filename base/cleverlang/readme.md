# CleverLang

CleverLang is a Kotlin-style systems programming language written in Lean 4 with built-in formal verification. Functions can carry `law` blocks proved over all inputs or refuted with concrete counterexamples, downward borrows avoid lifetime annotations, `Secret<T>` blocks timing side channels at compile time, and one source targets C, native executables, WebAssembly, JavaScript, GPU kernels, and Lean 4.

## Implementation notes

- Upstream public repository: [cleverlang/cleverlang](https://github.com/cleverlang/cleverlang).
- `code.clvr` and `test.clvr` contain the `average` function and `average_between` bit-vector law from the upstream README, verified via `clever prove`. A runnable console entry point using `main(io: Io)` awaits maintainer PR verification.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Pairing checked arithmetic, downward borrows, capability manifests, and Lean 4 proofs in one toolchain delivers strong guarantees for cryptographic and systems packages.
- Proof verification requires Lean 4 tooling, and the beta language and standard library may still break compatibility before 1.0.
