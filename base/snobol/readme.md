# SNOBOL

SNOBOL4 is a dynamically typed, garbage-collected string-processing language created at Bell Labs by David J. Farber, Ralph E. Griswold, and Ivan P. Polonsky. Computation revolves around first-class backtracking string patterns, associative `TABLE()` structures, and statement success-or-failure branching (`:S(...)` and `:F(...)`).

## Implementation notes

- Runs under CSNOBOL4 (`snobol4 -b`), which natively supports `-INCLUDE 'code.sno'` for separating pure `DEFINE(...)` functions from the CLI driver in `test.sno`.
- `test.sno` reads positional arguments and `--iterations` via CSNOBOL4's `HOST(2, index)` external argument function.
- `02-prime-sieve` uses a dense `ARRAY('0:' LIMIT, 1)` and 64-bit integer accumulation for exact prime sums.
- `03-word-frequency` extracts maximal ASCII letter spans with SNOBOL4's native `SPAN(...)` pattern operator, folds case via `REPLACE(WORD, &UCASE, &LCASE)`, tallies into a native `TABLE()`, converts to an array with `CONVERT(TBL, 'ARRAY')`, and orders entries via deterministic mergesort.
- `04-matrix-multiplication` performs `i-k-j` IEEE-754 double-precision `REAL` multiplication and formats exact 6-decimal output.

## Trade-offs

- Built-in pattern matching and `TABLE()` hash maps make text tokenization and counting concise without third-party libraries.
- Label-based goto control flow and absence of block syntax make deeply nested numerical loops more verbose than structured languages.
