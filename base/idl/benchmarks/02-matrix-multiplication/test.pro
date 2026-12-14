PRO test_matrix_multiply
  COMPILE_OPT idl2
  matrix_a = [[1.0D, 2.0D, 3.0D], [4.0D, 5.0D, 6.0D], [7.0D, 8.0D, 9.0D]]
  matrix_b = [[9.0D, 8.0D, 7.0D], [6.0D, 5.0D, 4.0D], [3.0D, 2.0D, 1.0D]]

  summary = matrix_multiply_summary(matrix_a, matrix_b)
  IF (ABS(summary.trace - 189.0D) GT 1.0D-4) OR $
     (ABS(summary.sum - 621.0D) GT 1.0D-4) OR $
     (ABS(summary.corner_first - 30.0D) GT 1.0D-4) OR $
     (ABS(summary.corner_mid - 69.0D) GT 1.0D-4) OR $
     (ABS(summary.corner_last - 90.0D) GT 1.0D-4) THEN BEGIN
    PRINT, 'FAIL matrix summary mismatch'
    EXIT, STATUS=1
  ENDIF

  PRINT, FORMAT='("size ", I0)', summary.size
  PRINT, FORMAT='("trace ", F0.6)', summary.trace
  PRINT, FORMAT='("sum ", F0.6)', summary.sum
  PRINT, FORMAT='("corners ", F0.6, " ", F0.6, " ", F0.6)', $
    summary.corner_first, summary.corner_mid, summary.corner_last
END

test_matrix_multiply
