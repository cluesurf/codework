FUNCTION byte_size, value
  COMPILE_OPT idl2
  widths = [0L, 1L, 2L, 4L, 4L, 8L, 8L, 0L, 0L, 16L, 0L, 0L, 2L, 4L, 8L, 8L]
  RETURN, widths[SIZE(value, /TYPE)]
END

small = 255B
wide = 1000LL
ratio = 0.5E0

PRINT, byte_size(small), byte_size(wide), byte_size(ratio)
END
