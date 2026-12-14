; Dedicated Short Code power opcodes: 12 = ^2, 11 = power
; Y0 = 2, Y1 = 3 -> X0 = 2 ** (3 ** 2) = 512
00 X1 03 Y1 12 00
00 X0 03 Y0 11 X1
; X2 = -(2 ** 2) = -4 (05 = unary minus)
00 X2 03 05 Y0 12
00 00 20 X0 08 00
