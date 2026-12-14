# PostScript

PostScript is a dynamically typed, stack-based page description language created at Adobe Systems. It pairs a postfix operand and dictionary stack machine with a 2D vector imaging model and Level 2/3 automatic garbage collection.

## Implementation notes

- Runs headless under Ghostscript (`gs -q -dNODISPLAY -dNOSAFER -dBATCH -sCODE={code} -- {source}`), where `test.ps` executes `CODE run` to load pure PostScript procedures from `code.ps` and reads CLI parameters from Ghostscript's `ARGUMENTS` array.
- `02-prime-sieve` stores prime flags in a packed string buffer (`string`, 1 byte per element) or array chunks and accumulates the prime sum across two base-`1000000000` integer limbs so exact totals remain safe on 32-bit PostScript integer interpreters.
- `03-word-frequency` tokenizes ASCII bytes directly, tallies counts in a native Level 2 auto-growing PostScript `dict`, and sorts `(word, count)` pairs deterministically with mergesort.
- `04-matrix-multiplication` executes `i-k-j` dense array multiplication and formats fixed 6-decimal floats cleanly.

## Trade-offs

- Built-in dictionaries, postfix procedures, and direct byte strings handle text processing cleanly.
- Standard PostScript `real` numbers use IEEE-754 32-bit single precision (and `string` length is capped at 65535 bytes on Level 2 implementations), reducing floating-point precision on large dense matrices compared to 64-bit `f64` languages.
