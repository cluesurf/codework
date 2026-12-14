# QuantoScript

QuantoScript is a compact, dynamically typed scripting language written as a single-file C99 amalgamation with four execution engines: a tree-walk interpreter, a bytecode virtual machine, an optional native C compiler for compute-heavy numeric code, and a WebAssembly target. It uses brace-delimited blocks, 1-based indexing, `maybe` and `try`/`oops` control keywords, and shared class references.

## Implementation notes

- Upstream public repository: [PySudo/QuantoScript](https://github.com/PySudo/QuantoScript).
- `01-hello-world` puts the upstream Quick Start `greet` function in `code.qs` and imports it via `from "code.qs" import greet` in `test.qs`, run through the bytecode VM with `qs vm`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Packaging the language in one C99 amalgamation with matching interpreter and bytecode VM semantics makes embedding and deployment simple.
- Dynamic typing, 1-based list and string indexing, and newline-only statement separation in method bodies diverge from mainstream C-family languages.
