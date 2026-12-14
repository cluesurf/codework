# Easytrieve

CA Easytrieve (Easytrieve Plus) is a statically typed mainframe batch report-generation language created by Pansophic Systems. It automates sequential and VSAM file traversal behind `FILE`, `JOB INPUT`, `PROC`, and `REPORT` blocks with fixed-point packed decimal (`P`), binary (`B`), and alphanumeric (`A`) fields.

## Implementation notes

- Targets Broadcom CA Easytrieve (`eztpa00`), separating reusable `PROC ... END-PROC` computation blocks in `code.ezt` from `FILE`, working-storage declarations, `JOB INPUT` drivers, and `DISPLAY` formatting in `test.ezt` (combined into `{buildDirectory}/program.ezt` or included via macro libraries).
- `02-prime-sieve` uses packed decimal `W 10 P 0` counters and sums (exact up to 19 decimal digits) over an `OCCURS` byte flag table.
- `03-word-frequency` scans sequential input lines through `JOB INPUT INFILE`, lowercases ASCII letters, tallies occurrences in an open-addressed hash table, and sorts deterministically by frequency descending then word ascending.
- `04-matrix-multiplication` executes `i-k-j` matrix multiplication over fixed-point high-precision packed decimal (`W 12 P 6`) cells and emits 6-decimal formatted lines.

## Trade-offs

- Declarative `JOB INPUT` file loops and packed decimal precision make batch reporting concise with minimal boilerplate.
- Static `OCCURS` array ceilings, absence of native IEEE-754 floating-point types in classic dialects, and proprietary mainframe licensing limit scalability on large arbitrary-size numerical inputs.
