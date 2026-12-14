FUNCTION byte_width, value
  COMPILE_OPT idl2
  widths = [0L, 1L, 2L, 4L, 4L, 8L, 8L, 0L, 0L, 16L, 0L, 0L, 2L, 4L, 8L, 8L]
  RETURN, widths[SIZE(value, /TYPE)]
END

small = 127B
port = 65535U
counter = 1000000000000LL

PRINT, byte_width(small), byte_width(port), byte_width(counter)
END
