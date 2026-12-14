# PowerBuilder PowerScript

PowerBuilder PowerScript is a statically typed, garbage-collected object-oriented language created by Powersoft and maintained by Appeon for client-server enterprise applications. It organizes logic into exported class objects (`.sru` non-visual user objects), providing 64-bit `longlong` integers, 64-bit IEEE-754 `double` floats, dynamic 1-based arrays, and embedded SQL.

## Implementation notes

- Authored as standard PowerBuilder `.sru` source exports targeting Appeon PowerBuilder (`pbc220`).
- Each benchmark isolates pure computational methods on the non-visual user object `n_codework` in `code.sru`, while `test.sru` defines `n_test_harness` to parse `CommandParm()`, handle `--iterations`, read input files with `FileOpen`/`FileReadEx`, and emit verified output.
- `02-prime-sieve` uses a dynamic `boolean` array and 64-bit `longlong` accumulation for exact prime sums.
- `03-word-frequency` tokenizes ASCII bytes using `AscA`/`CharA`, counts occurrences in an open-addressed hash table, and sorts deterministically with mergesort.
- `04-matrix-multiplication` performs dense row-major `double` `i-k-j` matrix multiplication and formats exact 6-decimal numbers via `String(ld_val, "0.000000")`.

## Trade-offs

- Native 64-bit integers, `double` math, and dynamic arrays handle algorithmic tasks cleanly inside PowerScript objects.
- Tight coupling to Windows PowerBuilder libraries (`.pbl`) and proprietary Appeon toolchains limits standalone headless execution on POSIX hosts.
