COMPILE_OPT idl2

matrix = [[1L, 2L], [3L, 4L]]
bias = [10L, 20L]

; Reform the 1D row bias to (2, 1), then replicate across both rows with REBIN.
expanded = REBIN(REFORM(bias, 2, 1), 2, 2, /SAMPLE)
result = matrix + expanded

PRINT, result
END
