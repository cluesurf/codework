FUNCTION sum_positive, items
  COMPILE_OPT idl2
  total = 0L
  FOREACH item, items DO BEGIN
    IF item LT 0 THEN CONTINUE
    total += item
  ENDFOREACH
  RETURN, total
END

PRINT, sum_positive([3L, -1L, 4L, -2L, 5L])
PRINT, sum_positive([-5L, -1L])
END
