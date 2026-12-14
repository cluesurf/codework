# Modula-2

Modula-2 is a statically typed, manually managed systems language designed by Niklaus Wirth around explicit separation between interface definitions (`DEFINITION MODULE`) and compiled bodies (`IMPLEMENTATION MODULE`).

## Implementation notes

- Compiled ahead of time with GNU Modula-2 (`gm2 -fiso -O2`) targeting ISO Modula-2 library modules.
- Each benchmark pairs `code.def` (declared in `extraFiles`) and `code.mod` for pure algorithm routines with `test.mod` for command-line argument parsing, `--iterations` repetition, file I/O, and formatted stdout output.
- `02-prime-sieve` uses `Storage.ALLOCATE` for a dense byte array and accumulates the prime total in 64-bit `LONGCARD`.
- `03-word-frequency` implements an open-addressed FNV-1a hash table over a dynamically grown character arena and mergesort for deterministic frequency-then-ASCII ordering.
- `04-matrix-multiplication` uses flat row-major `LONGREAL` buffers with `i-k-j` loop order and `RealStr.RealToFixed` for 6-decimal formatting.

## Trade-offs

- Strict separate compilation catches cross-module type mismatches without header text inclusion.
- Absence of generics, built-in hash maps, and variable-length standard strings increases manual pointer and buffer management code in text workloads.
