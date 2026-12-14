# Modula-3

Modula-3 is a statically typed, garbage-collected systems language created at DEC Systems Research Center and Olivetti. It enforces strict separation between safe modules and explicitly marked `UNSAFE` modules while supplying structural types, objects, checked exceptions, and generic interfaces.

## Implementation notes

- Built with Critical Mass Modula-3 (`cm3`) using generated `m3makefile` manifests inside `{buildDirectory}` that link against `libm3`.
- Each benchmark isolates its pure algorithm behind `code.i3` (`INTERFACE Code`, declared in `extraFiles`) and `code.m3` (`MODULE Code`), while `test.m3` (`MODULE Main`) handles `Params` CLI parsing, `--iterations`, file reading, and `IO`/`Fmt` output.
- `02-prime-sieve` allocates a traced `REF ARRAY OF BOOLEAN` on the safe heap and sums primes in 64-bit `LONGINT`.
- `03-word-frequency` uses `TextIntTbl.Default` from `libm3` for hash-table accumulation and a deterministic mergesort over `WordEntry` records.
- `04-matrix-multiplication` uses dense `REF ARRAY OF LONGREAL` buffers in `i-k-j` loop order with `Fmt.LongReal(..., Fmt.Style.Fix, prec := 6)`.

## Trade-offs

- Safe-by-default garbage collection, built-in `TextIntTbl` tables, and checked `Rd`/`Lex` exceptions eliminate manual memory cleanup bugs.
- Niche compiler distribution and the custom `m3makefile` build wrapper make setup heavier than modern single-command toolchains.
