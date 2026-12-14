COMPILE_OPT idl2

matrix = [[1L, 2L, 3L], [4L, 5L, 6L]]

; Dimension 1 sums across columns within each row; omitting it sums all elements.
row_sums = TOTAL(matrix, 1, /INTEGER)
all_sum = TOTAL(matrix, /INTEGER)

PRINT, row_sums
PRINT, all_sum
END
