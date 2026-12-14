# BASIC

BASIC is a procedural, imperative language family designed for approachable syntax and direct control flow. This suite targets structured modern BASIC compiled ahead of time with FreeBASIC (`fbc -lang fb -O 2`), which supports explicit static types, 64-bit `LongInt` integers, IEEE-754 `Double` arithmetic, user-defined `Type` records, heap pointers, and `#include once` modular compilation.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using only the FreeBASIC runtime with zero third-party packages.
- Pure algorithm routines live in `code.bas`, while CLI argument parsing (`Command(i)`), `--iterations` repetition loops, file I/O, and stdout printing live in `test.bas` via `#include once "code.bas"`.
- `02-prime-sieve` uses a dense `UByte` array with 64-bit `LongInt` totals for exact sums beyond 32-bit bounds.
- `03-binary-trees` allocates `TreeNode` records on the heap with `New` and releases each tree explicitly with `Delete`.
- `04-word-frequency` scans raw ASCII bytes into an open-addressed FNV-1a hash table backed by parallel arrays and sorts entries with iterative quicksort.
- `05-matrix-multiplication` executes dense row-major `Double` `i-k-j` loops and formats fixed 6-decimal outputs via a dedicated integer-scaled formatter.
- `06-expression-evaluator` builds tagged `ExprNode` records, walks lexical binding frames, and reports all five structured error tags cleanly.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because the standard FreeBASIC runtime does not bundle a native HTTP client pool, and the historical BASIC dialects (`dartmouth-basic`, `gw-basic`, `qbasic`) are tracked separately under their own folders. Manual heap freeing and the absence of a built-in generic hash map require explicit memory and table management in structured BASIC code.
