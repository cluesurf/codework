# Wolfram Language

Wolfram Language is a symbolic term-rewriting and scientific computing language where every construct is an M-expression tree evaluated by structural pattern matching. It ships with arbitrary-precision integers, packed IEEE-754 arrays (``Developer`ToPackedArray``), BLAS-backed matrix `Dot`, and built-in descriptive statistics.

## Implementation notes

- Each `code.wl` defines pure functions (`PrimeSieveSummary`, `MatrixMultiplySummary`, `GroupSummary`) loaded via `Get` from `test.wl`.
- `01-prime-sieve` implements the explicit Sieve of Eratosthenes using a mutable array of flags and accumulates exact arbitrary-precision integer sums without 64-bit overflow.
- `02-matrix-multiplication` converts dense inputs to machine-precision floating-point arrays (`N`) and computes `Dot`, `Tr`, `Total`, and corner entries.
- `03-group-summary` groups observations using `GroupBy` and `KeySort` and evaluates `Length`, `Mean`, `Median`, and sample `StandardDeviation`.

## Trade-offs

- Extensive built-in numerical, statistical, and symbolic primitives keep implementations concise, while commercial engine licensing and dynamic evaluation overhead separate it from ahead-of-time systems toolchains.
