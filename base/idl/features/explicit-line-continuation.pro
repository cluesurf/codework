FUNCTION compute_continued_total
  COMPILE_OPT idl2
  total = 10L + $
    20L + $
    30L
  RETURN, total
END

PRINT, compute_continued_total()
END
