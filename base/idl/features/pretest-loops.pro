FUNCTION halvings, n
  COMPILE_OPT idl2
  value = n
  steps = 0L
  WHILE value GT 1L DO BEGIN
    value /= 2L
    steps += 1L
  ENDWHILE
  RETURN, steps
END

PRINT, halvings(16L)
PRINT, halvings(1L)
END
