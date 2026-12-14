# Eiffel

Eiffel is a statically typed, pure object-oriented language designed by Bertrand Meyer around Design by Contract (`require`, `ensure`, and `invariant` assertions), void safety, multiple inheritance, generics, and automatic garbage collection. This suite targets EiffelStudio (`ec -batch -finalize -c_compile`), which compiles Eiffel classes through optimized C into standalone native executables.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using only the EiffelStudio `base` library (`$ISE_LIBRARY/library/base/base.ecf`) with zero external packages.
- Each benchmark respects Eiffel's one-class-per-file rule with `class CODE` in `code.e` (pure algorithm features with Design by Contract clauses) and `class TEST` in `test.e` (CLI argument parsing via `ARGUMENTS_32` and `--iterations` loops), wired together via `program.ecf`.
- `02-prime-sieve` uses a zero-based `SPECIAL [NATURAL_8]` buffer and 64-bit `INTEGER_64` accumulation.
- `03-binary-trees` uses `CODE` instances with `detachable CODE` child references and void-safe `attached` checks to exercise Eiffel's garbage collector.
- `04-word-frequency` counts ASCII words in a `HASH_TABLE [INTEGER_64, STRING]` and sorts `TUPLE [word: STRING; count: INTEGER_64]` entries with iterative quicksort.
- `05-matrix-multiplication` operates on contiguous `SPECIAL [REAL_64]` buffers in `i-k-j` order with a dedicated invariant 6-decimal formatter.
- `06-expression-evaluator` implements a recursive-descent S-expression parser and lexical scope stack reporting all five structured error tags cleanly.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because HTTP concurrency in Eiffel requires the optional EiffelNet and SCOOP concurrency libraries beyond the minimal `base` cluster. Whole-program C finalization produces fast native binaries with contract checking, at the expense of heavier clean compilation times than lightweight scripting toolchains.
