# Intent

Intent is a self-hosting Go-bootstrapped verification language that binds natural-language `intent` blocks directly to function `requires`/`ensures` clauses and entity `invariant` declarations via compiler-checked `verified_by` paths. `intentc verify` lowers contracts to Z3, while unproved obligations execute as runtime checks across Rust, JavaScript, and direct WebAssembly backends.

## Implementation notes

- Upstream public repository: [lhaig/intent](https://github.com/lhaig/intent).
- `01-hello-world` follows the upstream `examples/hello.intent` module structure with a pure contracted `greeting` function in `code.intent` and an `entry function main()` starter in `test.intent`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Resolved `verified_by` references stop natural-language goals from drifting away from formal contract clauses, and property tests generate automatically from contracts.
- CLI diagnostics remain plain text without structured JSON output, and the self-hosted compiler currently emits only the Rust backend.
