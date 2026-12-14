# Dartmouth BASIC

Dartmouth BASIC is the 1964 time-sharing imperative language created by John G. Kemeny and Thomas E. Kurtz. It uses numbered statements, explicit `LET` assignments, `FOR`/`NEXT` loops, `GOSUB`/`RETURN` subroutines, and global scalar and array storage.

## Implementation notes

- Targets classic Dartmouth-compatible BASIC interpreters (`vintage-basic`), concatenating the driver (`test.bas`, lines `10` to `990`) and reusable subroutines (`code.bas`, lines `1000` to `9990`) into a single numbered program inside `{buildDirectory}`.
- Variable names follow classic short BASIC identifier conventions (`A` to `Z` plus optional single digit and `$` string suffix) so every benchmark stays faithful to historical Dartmouth syntax.
- `02-prime-sieve` stores flags in `DIM F(N)` and accumulates the prime sum in IEEE-754 double-precision numeric scalars.
- `03-word-frequency` tokenizes ASCII letters via `MID$`, `ASC`, and `CHR$`, counts occurrences with an open-addressed hash table in parallel arrays, and orders entries deterministically with Shell sort.
- `04-matrix-multiplication` executes `i-k-j` loops over `A(I, K)` and `B(K, J)` into `C(I, J)` and formats fixed 6-decimal output with an explicit rounding subroutine.

## Trade-offs

- Numbered statements and immediate execution made interactive time-sharing approachable for beginners.
- Global variable scope, absence of named local parameters, and lack of portable command-line argument parsing constrain program modularity and large-file throughput.
