FUNCTION parallel_square, xs
  COMPILE_OPT idl2
  IF N_ELEMENTS(xs) EQ 0 THEN RETURN, !NULL
  ; Enable IDL's multi-threaded array thread pool for elementwise evaluation.
  CPU, TPOOL_MIN_ELTS=1
  ys = xs * xs
  RETURN, ys
END

PRINT, parallel_square([1L, 2L, 3L, 4L, 5L, 6L])
END
