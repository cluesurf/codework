FUNCTION sum_even_range, start_val, stop_val, step_val
  COMPILE_OPT idl2
  evens = [start_val : stop_val : step_val]
  RETURN, TOTAL(evens, /INTEGER)
END

PRINT, sum_even_range(2L, 10L, 2L)
END
