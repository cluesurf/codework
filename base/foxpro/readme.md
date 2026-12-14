# FoxPro

FoxPro (Visual FoxPro 9.0) is a dynamically typed, reference-counted xBase and embedded-SQL application language compiled to `.fxp` bytecode. It combines procedural `.prg` scripting, `DEFINE CLASS` object orientation, `TRY`/`CATCH` exception handling, and Rushmore-indexed in-memory cursors with native `SELECT ... FROM ... ORDER BY` SQL queries.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure Visual FoxPro syntax and built-in functions with zero external FLL libraries.
- Each benchmark isolates pure functions and classes in `code.prg` and loads them natively from `test.prg` via `SET PROCEDURE TO (ADDBS(JUSTPATH(SYS(16, 0))) + "code.prg") ADDITIVE`.
- `02-prime-sieve` uses a dense `DIMENSION` logical array and accumulates prime totals in VFP's 64-bit IEEE-754 numeric type (exact integer precision up to `2^53`).
- `03-binary-trees` defines a `TreeNode` class inheriting from `Custom` with `oLeft` and `oRight` object references to exercise Visual FoxPro's reference counting.
- `04-word-frequency` populates a Rushmore-indexed in-memory cursor (`CREATE CURSOR curWords`, `INDEX ON word TAG idxWord`, `SET COLLATE TO "MACHINE"`) and ranks entries with embedded `SELECT ... ORDER BY qty DESC, word ASC`.
- `05-matrix-multiplication` executes dense row-major `i-k-j` loops over `DIMENSION` numeric arrays and formats invariant 6-decimal outputs normalizing `-0.000000`.
- `06-expression-evaluator` implements a recursive-descent S-expression parser and lexical scope stack using Visual FoxPro `TRY`/`CATCH`/`THROW` to emit all five structured error tags.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Visual FoxPro executes inside a single-threaded 32-bit Windows apartment without built-in concurrent HTTP pools or POSIX command-line binary image pipelines. Discontinuation after Visual FoxPro 9.0 also restricts native execution to 32-bit Windows environments.
