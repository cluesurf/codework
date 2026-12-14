# BAML

Build structured LLM workflows and standalone agent programs with static type checking, runtime type persistence, typed error analysis, and built-in evaluation harnesses. Combines TypeScript-like surface syntax with Rust-inspired algebraic types, first-class prompt functions, runtime schema retention, and colorless green-thread concurrency that can run standalone or integrate with Python, TypeScript, Go, Java, and C#.

## Implementation notes

- Upstream public repository: [BoundaryML/baml](https://github.com/BoundaryML/baml).
- BAML runs standalone via the `baml` CLI and also generates typed clients for Python, TypeScript, Go, Java, and C#.
- Its compiler persists types at runtime and eliminates `any` casts so generated agent code stays checked across tool and LLM boundaries.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Runtime schema preservation, colorless green threads, and built-in test harnesses make structured agent engineering predictable.
- The standalone language runtime is evolving quickly across nightly releases while expanding beyond its original prompt-schema DSL.
