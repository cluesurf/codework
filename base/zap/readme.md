# Zap

Zap is an early-stage native functional programming language by Brian Cardarella and DockYard that compiles directly to native binaries via Zig's ZIR pipeline. It combines multi-clause pattern-matched functions, protocols, Elixir-inspired pipelines and atoms, pluggable ARC or arena memory managers, and opt-in BEAM-style lightweight processes.

## Implementation notes

- Upstream public repository: [DockYard/zap](https://github.com/DockYard/zap).
- Projects are configured with compile-time `build.zap` manifests, include the Zest test runner and `@doc` documentation generator, and cross-compile via Zig target triples.
- Licensed under MIT.

## Trade-offs

- Delivers native AOT executables without a VM while keeping functional pattern matching, macros, and optional actor supervision.
- Depends on a custom Zig compiler fork (`libzap_compiler.a`) and remains pre-1.0 with an evolving standard library.
