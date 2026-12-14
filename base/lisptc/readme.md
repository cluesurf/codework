# lisptc

lisptc is a deterministic Lisp interpreter written in TypeScript to serve as a symbolic runtime and REPL for self-modifying AI agents. Its base dialect provides closures, tail-call optimization, macros, quasiquote, modules, `try`/`catch`, and automatic bigint arithmetic promotion, while pluggable extensions add MCP tools, session memory, promises, taint-tracked secrets, and callable language models.

## Implementation notes

- Upstream public repository: [1hachem/lisptc](https://github.com/1hachem/lisptc).
- `code.ptc` is excerpted directly from `examples/basics.ptc` in the upstream repository, and `test.ptc` prints `"Hello, world!"` using the `echo` built-in.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Enforcing one-way dependency boundaries between the minimal interpreter and port-based extensions keeps the symbolic evaluator deterministic and testable.
- Interpretation inside a TypeScript runtime prioritizes agent tool orchestration and REPL state inspection over native compute throughput.
