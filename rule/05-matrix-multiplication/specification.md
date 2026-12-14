# 05. Matrix multiplication

Multiply two externally supplied square dense `f64` matrices `A` and `B` of dimension `N x N`.

## Command-line interface

```text
<program> <input_file>
```

## Input format

Whitespace-separated plain text:

1. Integer `N` (`N >= 1`).
2. `N * N` floating-point entries of matrix `A` in row-major order.
3. `N * N` floating-point entries of matrix `B` in row-major order.

## Standard algorithm

Compute `C[i][j] = sum_{k=0}^{N-1} A[i][k] * B[k][j]` using IEEE-754 64-bit floating-point arithmetic (`f64`) stored in dense row-major buffers (`i-k-j` loop order recommended).

## Required output

Let `mid = floor(N / 2)`. Format all floats to 6 decimal places (`%.6f`):

```text
size <N>
trace <trace>
sum <sum>
corners <C[0][0]> <C[mid][mid]> <C[N-1][N-1]>
```

## Validation rules

Independent reference verification checks exact `size` and absolute numerical error `<= 1e-4` on `trace`, `sum`, and all three corner elements.
