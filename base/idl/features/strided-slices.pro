FUNCTION every_second, numbers
  COMPILE_OPT idl2
  RETURN, numbers[1:6:2]
END

PRINT, every_second([0L, 1L, 2L, 3L, 4L, 5L, 6L, 7L])
END
