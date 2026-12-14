FUNCTION apply_all, ops, initial
  COMPILE_OPT idl2
  current = initial
  FOREACH op, ops DO BEGIN
    current = CALL_FUNCTION(op, current)
  ENDFOREACH
  RETURN, current
END

add_one = LAMBDA(x: x + 1L)
square = LAMBDA(x: x * x)
PRINT, apply_all([add_one, square], 3L)
END
