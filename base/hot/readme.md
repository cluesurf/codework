# Hot

Hot is a Rust-implemented, expression-oriented workflow language running on a bytecode VM with a Cranelift JIT tier and a durable event runtime. Flat `::namespace/fn` modules use immutable values, gradual typing with `where` boundary constraints, exhaustive enums, `Result` error propagation, `parallel` dataflow blocks, and `meta` blocks declaring webhooks, events, schedules, and auto-derived MCP tools.

## Implementation notes

- Upstream public repository: [hot-dev/hot](https://github.com/hot-dev/hot).
- `01-hello-world` puts a pure `greeting` function in `code.hot` and a starter namespace entry in `test.hot` executed with `hot run`.
- This is an emerging 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Built-in durability, event-derived workflow graphs, bundled release-aligned agent skills, and an integrated LSP support production backend workflows cleanly.
- Prefix function math and binding syntax without `=` require agent skills for reliable generation, and effects are not statically tracked by a solver.
