# hd-lang

hd-lang is a statically typed, indentation-based language compiling to WebAssembly for V8 and Wasmtime. Functions declare required algebraic effects after `$`, callers bind implementations through scoped `$.with(...)` providers, and `!` marks one-shot suspension points supporting sandboxed execution and durable resumable workflows.

## Implementation notes

- Upstream public repository: [HerringtonDarkholme/hd-lang](https://github.com/HerringtonDarkholme/hd-lang).
- `code.hd` uses the `Radio` and `Earth` algebraic effect example from the upstream README. `test.hd` uses the `pub fn main() -> void $ Console:` pattern from the upstream `hello.hd` test fixture.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Explicit effect rows, scoped providers, and built-in property tests make dependencies auditable and testable without mocking libraries.
- Execution is limited to WebAssembly hosts such as Node and Wasmtime, and the language and standard library remain experimental across early `0.0.x` releases.
