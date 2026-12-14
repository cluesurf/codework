# IDL

IDL (Interactive Data Language) is an array-oriented scientific language used widely in astronomy, solar physics, and remote sensing. It operates on column-major 0-indexed multi-dimensional arrays with whole-array slicing, `ULONG64` exact integer accumulators, and built-in matrix and statistical intrinsics.

## Implementation notes

- Each `code.pro` defines pure IDL functions (`prime_sieve_summary`, `matrix_multiply_summary`, `group_summary`), while `test.pro` invokes them on deterministic cases and halts with `EXIT, STATUS=1` on mismatch.
- `01-prime-sieve` uses vectorized slice striding (`is_prime[p*p:limit:p] = 0B`) and `TOTAL(..., /PRESERVE_TYPE)` on `ULONG64` indices for exact 64-bit prime sums.
- `02-matrix-multiplication` uses IDL's algebraic matrix multiply operator `##` (`C[column, row] = sum_k A[k, row] * B[column, k]`) on `DOUBLE` arrays.
- `03-group-summary` sorts and deduplicates category labels with `SORT` and `UNIQ`, computing `N_ELEMENTS`, `MEAN`, `MEDIAN(..., /EVEN)`, and sample `STDDEV`.

## Trade-offs

- Concise vectorized array operations and mature geospatial/astronomy libraries speed up scientific analysis, while case-insensitive legacy syntax, column-major indexing conventions, and proprietary licensing limit broader adoption.
