# Agentica

Agentica is a statically typed language with Ruby-derived `def`/`end` syntax, generics, `Result[T]` error handling with `try`, exhaustive `case` matching, and runtime capability sandbox flags. A self-hosted front end compiles to bytecode executed by a single C virtual machine binary.

## Implementation notes

- Upstream public repository: [agentica-lang/agentica](https://github.com/agentica-lang/agentica).
- `01-hello-world` splits the pure `greeting() -> String` function into `code.agc` and the `main() -> Void` entry point calling `puts` into `test.agc`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Enforcing one Ruby spelling per operation and emitting one stable JSON diagnostic code per stage simplifies automated edit loops.
- Staying in the 0.x series with a deliberately small feature set omits Ruby classes and mixins and prioritizes Linux for newer VM capabilities.
