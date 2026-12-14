DEFINE !matrix_multiply_summary (dimension=!TOKENS(1))
MATRIX.
COMPUTE n = !dimension.
COMPUTE mat_a = MAKE(n, n, 0).
COMPUTE mat_b = MAKE(n, n, 0).
LOOP i = 1 TO n.
  LOOP j = 1 TO n.
    COMPUTE idx = (i - 1) * n + j.
    COMPUTE mat_a(i, j) = idx.
    COMPUTE mat_b(i, j) = (n * n + 1) - idx.
  END LOOP.
END LOOP.

COMPUTE mat_c = mat_a * mat_b.
COMPUTE trace_val = TRACE(mat_c).
COMPUTE total_sum = MSUM(mat_c).
COMPUTE mid_idx = TRUNC(n / 2) + 1.
COMPUTE summary = {n, trace_val, total_sum, mat_c(1, 1), mat_c(mid_idx, mid_idx), mat_c(n, n)}.
PRINT summary /FORMAT="F14.6" /CLABELS="size" "trace" "sum" "c00" "cmid" "clast".
END MATRIX.
!ENDDEFINE.
