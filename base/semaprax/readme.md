# SEMAPRAX

SEMAPRAX is a Rust-implemented graph-native systems language whose `.spx` source projects into a deterministic versioned semantic graph. Declarations carry persistent `@id` identifiers, explicit `permit` and `uses` capability boundaries, ownership cleanup plans, and runtime contracts lowered through one shared HIR to C11 native binaries and WebAssembly.

## Implementation notes

- Upstream public repository: [wavect/semaprax](https://github.com/wavect/semaprax).
- `01-hello-world` declares an `@id`-tagged greeting helper in `code.spx` and an entry point starter stub in `test.spx`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Persistent IDs and revision-bound semantic patches prevent stale edits and clarify authority changes across refactors.
- Pre-alpha status leaves general lifetime features, SMT proof discharge, and a package ecosystem unbuilt, and full graph exports are much larger than raw text.
