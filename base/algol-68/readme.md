# ALGOL 68

ALGOL 68 is a statically typed, expression-oriented imperative language defined by an orthogonal Van Wijngaarden two-level grammar. It provides user-defined `MODE` records and unions, automatic garbage collection, flexible arrays, and structured transput I/O.

## Implementation notes

- Executed with Algol 68 Genie (`a68g`), which supports `PR read "code.a68" PR` inclusion and command-line arguments via `argc` and `argv`.
- Each benchmark separates pure procedures and `MODE` declarations in `code.a68` from CLI argument parsing, `--iterations` looping, and stdout printing in `test.a68`.
- `02-prime-sieve` uses `LONG INT` arithmetic for exact 64-bit prime sums over a dense `[0:limit]BOOL` array.
- `03-word-frequency` reads the input file via `open` on `stand in channel`, tokenizes ASCII letters, accumulates counts in a resizing open-addressed hash table, and sorts with deterministic mergesort.
- `04-matrix-multiplication` multiplies dense `[1:n, 1:n]REAL` arrays in `i-k-j` order and formats 6-decimal floats with `fixed(value, 0, 6)`.

## Trade-offs

- Orthogonal expression composition and `LONG` numeric modes keep algorithms concise without pointer arithmetic.
- Interpreting through Algol 68 Genie trades raw native machine-code speed for portability and interactive diagnostics compared to ahead-of-time native compilers.
