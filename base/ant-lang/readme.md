# Ant

Ant is a statically typed scripting language written in Go featuring union types, `Result` error values with `try`, pipe operators for data transformations, `defer` cleanup, and Go-backed goroutines, channels, and `select` blocks. It ships with an interactive REPL, formatter, documentation command, package lockfiles, LSP and DAP support, and a Go embedding API.

## Implementation notes

- Upstream public repository: [ant-src/ant](https://github.com/ant-src/ant).
- `01-hello-world` defines `greeting(): string` in `code.ant` and calls `println(greeting())` in `test.ant` using Ant syntax verified from the upstream README.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Tight Go integration provides immediate concurrency primitives and straightforward host embedding inside Go applications.
- Execution runs on a Go interpreter and runtime rather than compiling ahead of time to standalone native machine code.
