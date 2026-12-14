FUNCTION compress_values, mask, values
  COMPILE_OPT idl2
  idx = WHERE(mask NE 0, count)
  IF count EQ 0 THEN RETURN, !NULL
  RETURN, values[idx]
END

PRINT, compress_values([1B, 0B, 1B, 0B, 1B], [10L, 20L, 30L, 40L, 50L])
PRINT, ISA(compress_values([0B, 0B, 0B], [1L, 2L, 3L]), /NULL)
END
