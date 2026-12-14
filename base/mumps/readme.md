# MUMPS

MUMPS (also known as M) is a dynamically typed, string-oriented procedural language originally built for clinical and financial systems, centered on native sparse hierarchical B-tree arrays (local variables and persistent `^GLOBAL` stores). This suite targets YottaDB (`yottadb`), an open-source native-compiling MUMPS runtime compatible with ISO/IEC 11756 and GT.M.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure ISO MUMPS routines with zero external libraries.
- Each benchmark places pure reusable extrinsic functions and subroutines in `code.m` and invokes them natively from `test.m` via `$$FUNC^code(...)` and `DO PROC^code(...)` after compiling both routines into `{buildDirectory}`.
- `test.m` parses positional arguments and `--iterations` from `$ZCMDLINE` and writes exact lines to `$PRINCIPAL`.
- `02-prime-sieve` marks composite indices in a local sparse array and accumulates exact totals using YottaDB's 18-digit decimal arithmetic.
- `03-binary-trees` stores tree nodes in hierarchical local subscripted arrays (`TREE(id,"L")` and `TREE(id,"R")`) and releases trees explicitly with `KILL`.
- `04-word-frequency` leverages MUMPS's native B-tree collation directly, indexing lowercase ASCII words into `COUNTS(word)` and inverting into `SORTED(-count,word)` for deterministic count-descending, ASCII-ascending traversal via `$ORDER`.
- `05-matrix-multiplication` executes dense `i-k-j` loops over subscripted local arrays and normalizes leading zeros and `-0.000000` around `$JUSTIFY`.
- `06-expression-evaluator` implements a recursive-descent S-expression parser and lexical scope frame stack with explicit checks for all five structured error tags.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard ISO MUMPS lacks a built-in concurrent HTTP client pool and standard binary image pipelines. Strictly left-to-right expression evaluation without operator precedence requires explicit parentheses in numerical formulas, and sparse B-tree indexing trades dense array throughput for built-in ordered key-value storage.
