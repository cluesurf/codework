PRO test_group_summary
  COMPILE_OPT idl2
  categories = [ $
    'alpha', 'alpha', 'alpha', 'alpha', 'alpha', $
    'beta', 'beta', 'beta', 'beta', $
    'gamma', 'gamma', 'gamma' $
  ]
  values = [ $
    10.0D, 12.0D, 14.0D, 16.0D, 18.0D, $
    2.0D, 4.0D, 6.0D, 8.0D, $
    100.0D, 100.0D, 106.0D $
  ]

  rows = group_summary(categories, values)
  IF (N_ELEMENTS(rows) NE 3L) OR $
     (rows[0].count NE 5L) OR (ABS(rows[0].mean - 14.0D) GT 1.0D-6) OR $
     (rows[1].count NE 4L) OR (ABS(rows[1].median - 5.0D) GT 1.0D-6) OR $
     (rows[2].count NE 3L) OR (ABS(rows[2].median - 100.0D) GT 1.0D-6) THEN BEGIN
    PRINT, 'FAIL group summary mismatch'
    EXIT, STATUS=1
  ENDIF

  FOR i = 0L, N_ELEMENTS(rows) - 1L DO BEGIN
    PRINT, FORMAT='(A, " ", I0, " ", F0.6, " ", F0.6, " ", F0.6)', $
      rows[i].category, rows[i].count, rows[i].mean, rows[i].median, rows[i].stddev
  ENDFOR
END

test_group_summary
