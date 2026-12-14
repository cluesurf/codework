# Nirdosha

Nirdosha is a Rust-implemented systems language compiled through LLVM to native binaries without garbage collection, designed for AI-authored backend services. Functions and struct fields carry compile-checked `requires(role: ...)` access proofs, `effect(pure)` checks, Z3-verified `validate` postconditions, and `nfr(...)` latency and error-rate tracking hooks backed by ordinary Rust crates.

## Implementation notes

- Upstream public repository: [kannamma-labs/nirdosha](https://github.com/kannamma-labs/nirdosha).
- `01-hello-world` stages the upstream `examples/syntax/hello_nir.nir` program in `code.nir` and `test.nir`, built with `nirdosha build {source} -o {artifact}`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Enforcing role access gates, field redaction, pure effect boundaries, and Z3 postconditions at build time catches authorization and logic defects before deployment.
- Reference parameters do not yet have a full Rust-style exclusivity borrow checker beyond affine `box` tracking, and built-in cryptography is not FIPS 140-3 validated.
