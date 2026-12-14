COMPILE_OPT idl2

left_shift = ISHFT(3L, 2)
arith_right = FLOOR(-16L / 4.0D)
logical_right = ISHFT(ULONG(-16L), -2)

PRINT, left_shift, arith_right, logical_right
END
