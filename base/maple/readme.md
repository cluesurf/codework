# Maple

Maple is a computer algebra and scientific programming language combining a C expression-DAG kernel with procedural modules, hardware-float `Matrix` / `Array` storage (`datatype=float[8]`, `datatype=integer[1]`), `LinearAlgebra`, and `Statistics` packages.

## Implementation notes

- Each `code.mpl` defines typed Maple procedures (`PrimeSieveSummary`, `MatrixMultiplySummary`, `GroupSummary`) loaded by `test.mpl` via `read "code.mpl":`.
- `01-prime-sieve` allocates a compact 1-byte flag array (`datatype=integer[1]`) and accumulates exact Maple arbitrary-precision integers for the prime count, last prime, and sum.
- `02-matrix-multiplication` uses `datatype=float[8]` `Matrix` multiplication (`matrixA . matrixB`) and `LinearAlgebra:-Trace`.
- `03-group-summary` buckets observations into a Maple `table` and evaluates `Statistics:-Mean`, `Statistics:-Median`, and sample `Statistics:-StandardDeviation`.

## Trade-offs

- Exact arbitrary-precision arithmetic and rich symbolic and linear-algebra libraries support mathematical modeling directly, while proprietary runtime licensing and interpreted control loops limit standalone systems deployment.
