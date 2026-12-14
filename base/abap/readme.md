# ABAP

ABAP is SAP's statically typed, garbage-collected enterprise application language built around internal tables (`STANDARD`, `SORTED`, and `HASHED`), ABAP Objects classes, 64-bit `int8` integers, IEEE-754 `f` floating-point values, and integrated Open SQL.

## Implementation notes

- Authored in modern ABAP Objects (7.5+ syntax) and compatible with both SAP NetWeaver/BTP application servers and the open-source `@abaplint/transpiler` toolchain (`abaplint` and `abap_transpile`).
- Each benchmark defines a stateless public class `zcl_codework` in `code.abap` and a `REPORT z_test` harness in `test.abap` with `PARAMETERS` for inputs and `--iterations` repetition counts.
- `02-prime-sieve` uses a dense `STANDARD TABLE OF i` flag buffer and 64-bit `int8` accumulation for exact prime totals.
- `03-word-frequency` tokenizes ASCII letters, accumulates occurrences in an ABAP `HASHED TABLE ... WITH UNIQUE KEY word`, copies into a standard table, and applies ABAP's native `SORT ... BY count DESCENDING word ASCENDING`.
- `04-matrix-multiplication` uses dense row-major IEEE-754 `f` internal tables in `i-k-j` loop order with exact 6-decimal formatting (`DECIMALS = 6`).

## Trade-offs

- Built-in hashed internal tables and declarative multi-key `SORT` simplify business aggregation and frequency workloads.
- Execution outside SAP application servers relies on third-party transpilers, and 1-based internal table indexing adds overhead to tight numerical loops compared to native C-style arrays.
