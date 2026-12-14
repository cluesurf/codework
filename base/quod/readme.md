# Quod

Quod is a self-hosted verification language whose compiler bundles Z3 to prove preconditions, postconditions, loop invariants, and termination measures. Its defining rule checks contract completeness so a contract that admits two different results for the same input fails compilation with a witness unless marked `loose`.

## Implementation notes

- Upstream public repository: [quod-lang/quodlang](https://github.com/quod-lang/quodlang).
- `01-hello-world` places a contracted `greeting` function in `code.quod` and a console-capability entry starter stub in `test.quod`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Completeness checking and sealed `contracts.lock` files stop agents from weakening specifications to satisfy the verifier.
- Nonlinear arithmetic and deep quantifiers can cause Z3 timeouts, and code generation to Python, C#, and Rust is tested rather than formally proved.
