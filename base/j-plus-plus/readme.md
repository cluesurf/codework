# J++

J++ is an experimental language treating semantic questions and methods as composable first-class values inside a standalone Rust kernel (`jpp`). Programs declare explicit call, cost, and depth budgets, route items across accepted, ignored, and undecided streams, and support offline execution replay from recorded ledgers.

## Implementation notes

- Upstream public repository: [Towow-ai/jpp](https://github.com/Towow-ai/jpp).
- `01-hello-world` uses verified `.jpp` `fn`, `let`, and record-value syntax from `rust/examples/sieve.jpp` and `rust/examples/tally.jpp` in `code.jpp` and `test.jpp`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Treating semantic judgments and continuation states as explicit values with recorded ledgers allows deterministic offline replay and bounded budget control.
- The standalone `.jpp` source toolchain is an early alpha release whose live semantic calls require a configured JEV backend and whose reusable library layer is still maturing.
