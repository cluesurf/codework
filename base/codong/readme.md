# Codong

Codong is a Go-implemented language built around having one canonical operation per backend task. It bundles nine dependency-free modules (`web`, `db`, `http`, `llm`, `fs`, `json`, `env`, `time`, `error`), propagates structured errors carrying `code`, `fix`, and `retry` fields via `?`, and runs through an AST interpreter (`codong eval`) or Go-compiled native binaries (`codong build`).

## Implementation notes

- Upstream public repository: [brettinhere/Codong](https://github.com/brettinhere/Codong).
- `01-hello-world` puts a pure `greeting()` function in `code.cod` and prints the greeting in `test.cod`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Collapsing stdlib choices and emitting machine-actionable `fix`/`retry` error envelopes cuts ambiguity on common CRUD and web workloads.
- Early v0.1 releases ship Linux and macOS binaries without Windows builds or an MCP server yet.
