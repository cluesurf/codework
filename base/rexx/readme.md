# REXX

REXX is a dynamically typed, garbage-collected scripting language designed by Mike Cowlishaw at IBM. Every value is represented as a character string with built-in arbitrary-precision decimal arithmetic (`NUMERIC DIGITS`), associative stem variables, and declarative `PARSE` string templates.

## Implementation notes

- Targets Open Object REXX (`rexx`), separating pure `::routine ... public` routines in `code.rexx` from the CLI harness in `test.rexx` loaded via `::requires 'code.rexx'`.
- Every script enables `signal on novalue` so misspelled identifiers raise errors instead of silently evaluating to their uppercase symbol names.
- `02-prime-sieve` sets `numeric digits 18`, marks composites in a stem array (`is_prime.`), and computes exact integer prime sums without 32-bit overflow.
- `03-word-frequency` tokenizes ASCII letters with `verify`/`substr`/`translate`, counts words in an ooREXX `.table` (hash table), and orders entries deterministically via mergesort.
- `04-matrix-multiplication` performs dense `i-k-j` matrix multiplication at `numeric digits 17` and formats output cleanly to 6 decimal places using REXX's native `format(val, , 6)`.

## Trade-offs

- Arbitrary-precision decimal math, associative stems, and built-in `format` make numeric formatting and text scripting concise.
- Representing numbers as decimal strings makes tight numerical loops such as dense matrix multiplication slower than hardware IEEE-754 compiled languages.
