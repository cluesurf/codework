COMPILE_OPT idl2

cube = REFORM(INDGEN(12) + 1L, 2, 3, 2)
permuted = TRANSPOSE(cube, [1, 0, 2])
PRINT, SIZE(permuted, /DIMENSIONS)

mat = [[1L, 2L, 3L], [4L, 5L, 6L]]
PRINT, TRANSPOSE(mat, [1, 0])
END
