# Gallowglass

Gallowglass is a statically typed functional language targeting the PLAN graph-reduction VM (Reaver). Its lexer enforces strict naming classes (`snake_case` values, `PascalCase` types, single-letter type and row variables), normalizes ASCII operators to canonical Unicode, supports algebraic effect rows and handlers, and emits round-trip-verified Glass IR exposing dictionaries and BLAKE3 content-addressed pins.

## Implementation notes

- Upstream public repository: [sigilante/gallowglass](https://github.com/sigilante/gallowglass).
- `01-hello-world` places a pure `greeting : Text` definition in `code.gls` and a starter entry module in `test.gls`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Lexer-enforced naming classes and explicit Glass IR let agents inspect elaboration and pin hashes directly.
- Contract clauses and refinement predicates are currently parsed rather than solver-checked, unannotated functions are not yet enforced pure, and deep recursion on the Python evaluator hits recursion limits without Reaver jets.
