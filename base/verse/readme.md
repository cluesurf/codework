# Verse

Verse is a statically typed functional-logic programming language designed by Epic Games for Unreal Engine and Unreal Editor for Fortnite (UEFN). Expressions carry explicit effect specifiers (`<decides>`, `<transacts>`, `<suspends>`), failable indexing and lookup roll back automatically on failure, and structured concurrency (`sync`, `race`, `rush`, `branch`) is built into the language.

## Implementation notes

- Implements six general-purpose algorithmic benchmarks (`01-hello-world` through `06-expression-evaluator`) with pure Verse functions, structs, and classes in `code.verse` invoked by verification harnesses in `test.verse`.
- `02-prime-sieve` uses mutable arrays (`var Composite : []logic`) and integer bounds checks inside failure-context `if` blocks.
- `03-binary-trees` models recursive tree nodes with `?tree_node` optional fields and computes exact check sums across depth sweeps.
- `04-word-frequency`, `05-matrix-multiplication`, and `06-expression-evaluator` run deterministic in-memory inputs through pure Verse modules because Verse in UEFN exposes no standalone POSIX CLI filesystem API.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Verse executes inside the Unreal Engine / UEFN simulation sandbox without arbitrary loopback HTTP clients or raw binary PPM/PGM filesystem I/O. Transactional failure contexts prevent partial state corruption at the cost of extra explicit `<decides>` handling on every array index and map lookup.
