# Sober

Achieve memory safety, data-race freedom, and predictable per-connection memory bounds in a minimal Go-like static language compiled straight to native ELF binaries without GC or lifetimes. Forbids reference and pointer types completely so every value belongs to its lexical block region, allowing the compiler to share or copy immutable values transparently while guaranteeing deterministic parallel outputs.

## Implementation notes

- Upstream public repository: [sober-lang/sober](https://github.com/sober-lang/sober).
- Sober compiles Go-shaped value-oriented `.sober` programs straight to static Linux x86-64 ELF binaries with lexical block regions and no GC or borrow checker.
- Because references cannot exist as values and mutable state cannot cross task boundaries, parallel runs remain memory-safe and data-race-free.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Per-connection task regions bound server memory cleanly and eliminate lifetime annotations.
- Omitting pointer/reference types and targeting Linux x86-64 only narrows platform reach and graph-mutation patterns.
