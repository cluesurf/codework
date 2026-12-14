FUNCTION count_digits, n
  COMPILE_OPT idl2
  value = ABS(n)
  digits = 0L
  REPEAT BEGIN
    digits += 1L
    value /= 10L
  ENDREP UNTIL value EQ 0L
  RETURN, digits
END

PRINT, count_digits(0L)
PRINT, count_digits(4096L)
END
