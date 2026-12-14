Union FloatBits
    f As Single
    bits As ULong
End Union

Dim As FloatBits u
u.f = 1.0!
Print Hex(u.bits, 8), SizeOf(FloatBits)
