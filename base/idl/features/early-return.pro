FUNCTION first_even, nums
  COMPILE_OPT idl2
  FOREACH value, nums DO BEGIN
    IF (value MOD 2L) EQ 0L THEN RETURN, value
  ENDFOREACH
  RETURN, -1L
END

PRINT, first_even([1L, 3L, 8L, 10L])
PRINT, first_even([1L, 3L, 5L])
END
