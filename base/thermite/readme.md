# Thermite

Thermite is a contract-first systems language whose Forge toolchain lowers certified programs to Rust for hosted Linux executables or freestanding `no_std` libraries. Every function carries mandatory `req`, `ens`, and `fx` clauses, and Forge grades each obligation along an assurance ladder from explicit trust escapes and runtime contracts up to Verus/Z3 proofs and Lean-checked reconstruction.

## Implementation notes

- Upstream public repository: [Corvidae-Coding-Projects/Thermite](https://github.com/Corvidae-Coding-Projects/Thermite).
- `01-hello-world` declares a pure `greeting` helper in `code.th` and a `main` entry stub in `test.th`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Per-obligation certificates and typed-hole workflows (`forge goal` / `forge fill`) prevent weak boundaries from hiding behind verified code elsewhere.
- The complete verification stack requires Rust, Verus, Lean 4, Mathlib, and Z3 and is currently tested primarily on x86-64 Linux.
