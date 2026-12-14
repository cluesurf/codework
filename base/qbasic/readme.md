# QBasic

QBasic is Microsoft's structured, line-number-free BASIC dialect introducing local `SUB` and `FUNCTION` procedures, user-defined `TYPE` records, `DO`/`LOOP` blocks, and `$INCLUDE` modular source files.

## Implementation notes

- Compiled ahead of time with QB64 Phoenix Edition (`qb64pe`), which compiles QBasic/QuickBASIC source cleanly via C++ into standalone console executables (`$CONSOLE:ONLY`).
- Each benchmark isolates pure `SUB` and `FUNCTION` implementations inside `code.bas` and loads them from `test.bas` via the standard QuickBASIC metacommand `'$INCLUDE: 'code.bas'`.
- `test.bas` parses positional CLI arguments and `--iterations` through `COMMAND$` (`_COMMANDCOUNT` / `COMMAND$(i)`).
- `02-prime-sieve` uses a dense `_UNSIGNED _BYTE` flag array with `_INTEGER64` accumulation for exact sums past 32-bit integer limits.
- `03-word-frequency` implements ASCII tokenization, an open-addressed FNV-1a hash table over `WordEntry` records, and iterative mergesort.
- `04-matrix-multiplication` uses flat row-major `DOUBLE` buffers in `i-k-j` order with exact 6-decimal formatting.

## Trade-offs

- Dropping mandatory line numbers and adding typed records and local procedures makes QBasic markedly cleaner than earlier DOS BASICs.
- Built-in string immutability and lack of native generic hash maps require explicit array-backed table structures for text indexing.
