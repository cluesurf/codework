# Dhall

Dhall is a total, statically typed functional configuration language based on System F omega. Every well-typed expression normalizes in finite steps with no arbitrary I/O or non-terminating recursion.

## Implementation notes

- Evaluated offline via `dhall --file` with zero remote URL imports and zero external Prelude dependencies.
- Pure types, functions, and configuration templates live in `code.dhall`, while `test.dhall` verifies expected normal forms using Dhall's built-in `assert : a === b` equivalence checks.
- Service defaults and overrides compose through record update (`//`) over typed `Healthcheck` and `ServiceManifest` records.
- Policy validation uses tagged unions (`Environment`, `ContainerUser`, `ImageTag`) and `Natural/subtract` bounds checks so every case is exhaustively typed.

## Trade-offs

- Guaranteed termination, static types, and built-in equational assertions prevent malformed configuration output at typecheck time.
- Excluding general recursion and built-in text inspection primitives makes string-based checks verbose without explicit algebraic types or Prelude helpers.
