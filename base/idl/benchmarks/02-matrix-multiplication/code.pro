FUNCTION matrix_multiply_summary, matrix_a, matrix_b
  COMPILE_OPT idl2
  dims = SIZE(matrix_a, /DIMENSIONS)
  dimension = dims[0]
  matrix_c = DOUBLE(matrix_a) ## DOUBLE(matrix_b)

  trace_val = 0.0D
  FOR i = 0L, dimension - 1L DO BEGIN
    trace_val = trace_val + matrix_c[i, i]
  ENDFOR

  total_sum = TOTAL(matrix_c, /DOUBLE)
  mid_index = dimension / 2L

  RETURN, { $
    size: dimension, $
    trace: trace_val, $
    sum: total_sum, $
    corner_first: matrix_c[0, 0], $
    corner_mid: matrix_c[mid_index, mid_index], $
    corner_last: matrix_c[dimension - 1L, dimension - 1L] $
  }
END
