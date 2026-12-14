# xBase

xBase is the dynamically typed, garbage-collected family of database scripting languages descended from dBASE II and III. Modern open-source Harbour (`hbmk2`) compiles xBase `.prg` modules to native C binaries with 64-bit integers, IEEE-754 doubles, native hash tables (`hb_Hash()`), codeblocks, and full POSIX file I/O.

## Implementation notes

- Compiled ahead of time with Harbour (`hbmk2 -q -o{artifact} {source} {code}`), linking pure `FUNCTION` implementations in `code.prg` directly with `PROCEDURE Main(...)` in `test.prg`.
- `test.prg` reads positional CLI arguments and `--iterations` via `hb_AParams()` and writes exact lines with `OutStd()`.
- `02-prime-sieve` allocates a dense boolean array (`AFill(Array(nLimit + 1), .T.)`) and sums primes in Harbour's native 64-bit integer arithmetic.
- `03-word-frequency` extracts maximal lowercase ASCII letter runs, counts directly into a native Harbour hash table (`hb_Hash()`), and sorts entries with `ASort()` using a deterministic codeblock comparator.
- `04-matrix-multiplication` executes dense row-major IEEE-754 `i-k-j` matrix multiplication and formats exact 6-decimal output with `LTrim(Str(nVal, 24, 6))`.

## Trade-offs

- Built-in hash tables, `ASort` codeblocks, and C compilation via Harbour make xBase practical beyond DBF table scripting.
- Dynamic value boxing inside Harbour's VM adds per-operation overhead on tight numerical inner loops compared to statically typed C or Pascal.
