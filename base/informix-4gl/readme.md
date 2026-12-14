# Informix-4GL

Informix-4GL is a statically typed, database-oriented fourth-generation language designed for Unix business applications, screen forms, and batch reports. Modern open-source Aubit 4GL (`4glpc`) compiles `.4gl` modules to C and native executables with `DECIMAL`/`BIGINT`, IEEE-754 `FLOAT` (64-bit double), dynamic arrays, and `channel` file I/O.

## Implementation notes

- Compiled ahead of time with Aubit 4GL (`4glpc -o {artifact} {code} {source}`), linking pure `FUNCTION` modules in `code.4gl` directly with the `MAIN` CLI harness in `test.4gl`.
- `test.4gl` parses command-line arguments and `--iterations` via standard Informix-4GL `NUM_ARGS()` and `ARG_VAL(i)`.
- `02-prime-sieve` uses a dense `SMALLINT` flag array and `DECIMAL(18, 0)` accumulation for exact prime totals.
- `03-word-frequency` reads UTF-8 lines with `channel::open_file` and `channel::read`, tokenizes ASCII letters, hashes into an open-addressed table, and sorts deterministically with Shell sort.
- `04-matrix-multiplication` multiplies dense row-major IEEE-754 `FLOAT` matrices in `i-k-j` order and formats exact 6-decimal output via `USING`.

## Trade-offs

- Tight SQL cursor integration, multi-file native compilation, and declarative `USING` format masks simplify database reporting.
- Static array sizing in classic Informix-4GL and lack of native hash maps require explicit table sizing for general text and numeric algorithms.
