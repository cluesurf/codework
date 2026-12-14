# PL/I

PL/I is a statically typed, block-structured procedural language designed by IBM to unify scientific computation, decimal business data processing, and low-level systems control. It provides `CONTROLLED` and `BASED` dynamic arrays, `ON` exception units, `FIXED DECIMAL` and `FLOAT BINARY(53)` numeric precision, and structured `EDIT`-directed I/O.

## Implementation notes

- Targets Iron Spring PL/I (`plic`) and IBM Enterprise PL/I conventions, with pure procedures in `code.pli` included into the `OPTIONS(MAIN)` driver `test.pli` via `%INCLUDE 'code.pli';`.
- `02-prime-sieve` allocates a `CONTROLLED` byte flag array (`ALLOCATE IS_PRIME(0:LIMIT)`) and accumulates the prime sum in `FIXED DECIMAL(15)` for exact 15-digit totals.
- `03-word-frequency` reads UTF-8 lines with `ON ENDFILE`, scans ASCII letters via `INDEX`/`TRANSLATE`, tallies counts in an open-addressed hash table, and sorts deterministically with mergesort.
- `04-matrix-multiplication` allocates `CONTROLLED` `FLOAT BINARY(53)` matrices, executes `i-k-j` loops, and formats fixed 6-decimal numbers cleanly with `PUT EDIT` / `TRIM`.

## Trade-offs

- Rich built-in numeric types, `ALLOCATE`/`FREE` arrays, and `ON`-unit condition handling handle both numerical and record workloads natively.
- Lack of reserved keywords and complex implicit type conversion rules demand careful `DECLARE` discipline to prevent unintended coercions.
