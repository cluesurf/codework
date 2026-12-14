# Logo

Logo is a dynamically typed, garbage-collected Lisp dialect created by Wally Feurzeig, Seymour Papert, and Cynthia Solomon. It replaces outer S-expression parentheses with whitespace-delimited procedure calls (`TO ... END`), first-class words and lists, arrays, and property lists.

## Implementation notes

- Targets Berkeley Logo (`ucblogo`), loading pure algorithm procedures from `code.lgo` inside `test.lgo` via `LOAD "code.lgo`.
- `02-prime-sieve` allocates a zero-origin array (`(ARRAY (:limit + 1) 0)`) and accumulates the exact integer sum in UCBLogo's double-precision numeric representation, formatted with `FORM :sum 0 0`.
- `03-word-frequency` scans ASCII letters via `ASCII` and `CHAR`, tallies word counts with UCBLogo property lists (`PPROP` and `GPROP`), and sorts entries deterministically with recursive mergesort.
- `04-matrix-multiplication` stores dense matrices in flat arrays, computes `C = A * B` in `i-k-j` order, and formats fixed 6-decimal output with `FORM :val 0 6`.

## Trade-offs

- Prefix procedure syntax, built-in property lists, and arbitrary list processing make symbolic tasks concise.
- Dynamic variable scoping and tree-walking interpretation limit throughput on large numerical or text workloads compared to compiled languages.
