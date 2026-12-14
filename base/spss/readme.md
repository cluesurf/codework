# SPSS

SPSS Syntax is a period-terminated statistical command language originally developed for IBM SPSS Statistics and also executed by the open-source GNU PSPP engine. It pairs dataset transformations (`COMPUTE`, `AGGREGATE`, `EXAMINE`) with a `MATRIX ... END MATRIX` language for dense numerical routines.

## Implementation notes

- `01-prime-sieve` and `02-matrix-multiplication` define reusable macros (`!prime_sieve` and `!matrix_multiply_summary`) in `code.sps` backed by the SPSS `MATRIX` processor.
- `03-group-summary` defines `!group_summary` in `code.sps` computing per-category count, mean, median, and sample standard deviation via `EXAMINE` and `AGGREGATE`.
- Each `test.sps` loads `code.sps` with `INSERT FILE='code.sps'.` and runs deterministic checks.

## Trade-offs

- Rich variable/value metadata dictionaries and self-documenting batch logs support reproducible survey and social-science analysis, while rigid period-terminated command syntax and limited general-purpose data structures make non-tabular algorithms verbose.
