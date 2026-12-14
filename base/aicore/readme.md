# AICore

AICore is a Rust-implemented language targeting native binaries through LLVM IR and `clang`. A deterministic JSON IR serves as the canonical program with idempotent text views, every function declares transitive `effects` and `capabilities` sets, resource lifecycles guard against double-close or use-after-close, and a restricted integer verifier discharges or retains `requires`/`ensures` contracts.

## Implementation notes

- Upstream public repository: [keaz/aicore](https://github.com/keaz/aicore).
- `01-hello-world` puts a pure `greeting() -> String` function in `code.aic` and an `effects { io } capabilities { io }` `main` calling `println_str` in `test.aic`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Stable JSON and SARIF diagnostics, versioned CLI contracts, and symbol-addressed patching (`aic context`, `aic query`, `aic patch`) fit automated agent repair loops directly.
- Heap memory freeing is not yet implemented, Windows builds are unfinished, and the contract verifier handles only a restricted integer subset without an SMT solver.
