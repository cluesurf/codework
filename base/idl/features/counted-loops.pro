FUNCTION sum_squares, start_val, end_val
  COMPILE_OPT idl2
  total = 0L
  FOR i = start_val, end_val, 1L DO BEGIN
    total += i * i
  ENDFOR
  RETURN, total
END

PRINT, sum_squares(1L, 5L)
PRINT, sum_squares(1L, 3L)
END
