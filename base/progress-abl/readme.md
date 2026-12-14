# Progress ABL

Progress OpenEdge ABL (formerly Progress 4GL) is a statically typed, bytecode-compiled business language uniting relational record buffers, in-memory indexed `TEMP-TABLE` collections, 64-bit `INT64` integers, arbitrary-scale `DECIMAL` math, and persistent procedure handles.

## Implementation notes

- Runs headless in OpenEdge batch mode (`_progres -b -p {source} -param ...`), passing arguments through `SESSION:PARAMETER`.
- Each benchmark loads `code.p` via `RUN code.p PERSISTENT SET hCode.` and calls its pure internal procedures from `test.p`, then releases the handle cleanly with `DELETE PROCEDURE hCode.`.
- `02-prime-sieve` allocates a dynamic `LOGICAL EXTENT` array (`EXTENT(lIsPrime) = iLimit + 1`) and accumulates exact 64-bit sums in `INT64`.
- `03-word-frequency` leverages OpenEdge's native indexed `TEMP-TABLE` (`idxWord` unique primary lookup index plus `idxSort` composite descending-count / ascending-word index) for fast, idiomatic counting and deterministic output ordering.
- `04-matrix-multiplication` uses dense `DECIMAL EXTENT` buffers in `i-k-j` order and exact 6-decimal formatting via `STRING(dVal, "->>>>>>>>>>>>>>>9.999999")`.

## Trade-offs

- Indexed `TEMP-TABLE` buffers and `FOR EACH` queries make relational and aggregation tasks concise without custom hash tables or sort routines.
- OpenEdge ABL relies on proprietary AVM runtimes and lacks an IEEE-754 hardware `f64` type, using fixed-point `DECIMAL` arithmetic for floating-point workloads.
