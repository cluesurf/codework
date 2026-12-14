# Pyfun

Pyfun is an F#-inspired functional programming language implemented in Rust that compiles `.pyfun` modules to readable Python 3.12 code with no separate runtime library. Its static compiler enforces Hindley-Milner type inference, algebraic data types, exhaustive pattern matching, inferred effects, and compile-time units of measure before emitting Python.

## Implementation notes

- Upstream public repository: [simontreanor/Pyfun](https://github.com/simontreanor/Pyfun).
- `01-hello-world` puts the upstream `grade` pattern-matching function in `code.pyfun` and imports the sibling module as `Code` in `test.pyfun` following the upstream multi-file module convention, executed via `pyfun run`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Emitting plain Python lets teams and classrooms keep CPython and the Python package ecosystem while enforcing static typing, null safety, and exhaustive matches at compile time.
- Runtime execution speed remains governed by CPython, and interop with external Python libraries requires explicit `extern` type and purity annotations.
