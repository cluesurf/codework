# GW-BASIC

GW-BASIC is Microsoft's line-numbered MS-DOS BASIC dialect introducing structured `WHILE`/`WEND` loops, explicit type suffixes (`%` integer, `!` single, `#` double, `$` string), `DEFDBL`/`DEFINT`, and direct sequential file I/O.

## Implementation notes

- Runs under PC-BASIC (`pcbasic --cli`), an open-source interpreter faithful to Microsoft GW-BASIC 3.23.
- `buildCommand` merges the harness (`test.bas`, lines `10` to `990`) with pure computational subroutines (`code.bas`, lines `1000` to `9990`) into `{buildDirectory}/program.bas`.
- `02-prime-sieve` uses double-precision (`#`) accumulators for exact integer sums and bit-packs prime flags into `INTEGER` (`%`) words (`16` flags per word) to respect GW-BASIC's tight segment footprint.
- `03-word-frequency` reads text lines via `OPEN ... FOR INPUT AS #1`, scans ASCII letters with `MID$` and `ASC`, hashes words into an open-addressed table, and sorts deterministically by frequency descending then ASCII ascending.
- `04-matrix-multiplication` uses `DOUBLE` (`#`) dense matrices in `i-k-j` order and formats 6-decimal numbers cleanly without leading spaces.

## Trade-offs

- Built-in `WHILE`/`WEND` and explicit double precision improve clarity over earlier line-numbered BASIC dialects.
- Original GW-BASIC enforces a 64 KB workspace across program text, variables, and string heap, so very large `N` bounds or multi-megabyte inputs exceed native 16-bit memory ceilings.
