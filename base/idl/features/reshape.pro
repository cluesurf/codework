COMPILE_OPT idl2

flat = [1L, 2L, 3L, 4L, 5L, 6L]

; IDL dimensions are (columns, rows): 2x3 matrix has 3 columns and 2 rows.
m2x3 = REFORM(flat, 3, 2)
m3x2 = REFORM(flat, 2, 3)

PRINT, m2x3
PRINT, m3x2
END
