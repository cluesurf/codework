# Natural

Software AG Natural is a statically typed, fourth-generation enterprise language paired with Adabas databases and mainframe/Unix batch runtimes. It separates main programs (`.nsp`) from parameterized subprograms (`.nsn`) invoked through `CALLNAT`, with dynamic strings (`(A) DYNAMIC`), resizable `X-ARRAY` storage (`EXPAND ARRAY`), packed decimal `(P15)` arithmetic, and 64-bit IEEE-754 `(F8)` floats.

## Implementation notes

- Runs under Software AG Natural batch mode (`natural batchmode`), keeping pure `DEFINE DATA PARAMETER` subprograms in `code.nsn` and `DEFINE DATA LOCAL` harness drivers in `test.nsp`.
- `02-prime-sieve` resizes a logical `X-ARRAY` (`#IS-PRIME (L/1:*)`) to the runtime bound and accumulates exact prime totals in packed decimal `(P15)`.
- `03-word-frequency` reads input records via `READ WORK FILE 1`, scans ASCII letters with `EXAMINE`/`SUBSTR`, tallies counts in an open-addressed hash table, and sorts deterministically with Shell sort.
- `04-matrix-multiplication` expands `(F8/1:*)` dense buffers, multiplies in `i-k-j` order, and formats fixed 6-decimal output using Natural's `MOVE EDITED` edit masks.

## Trade-offs

- Packed decimal precision, dynamic `X-ARRAY` allocation, and built-in Adabas record verbs streamline transaction and reporting systems.
- Proprietary runtime licensing, 1-based array indexing, and lack of built-in hash maps constrain portability outside Software AG installations.
