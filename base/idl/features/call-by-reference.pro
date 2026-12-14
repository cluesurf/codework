PRO swap_values, left, right
  COMPILE_OPT idl2
  ; Variables passed to IDL routines are passed by reference by default.
  saved = left
  left = right
  right = saved
END

alpha = 10L
beta = 25L
swap_values, alpha, beta
PRINT, alpha, beta
END
