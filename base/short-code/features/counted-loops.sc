; Loop i (X0) from 1 to 5 accumulating sum of squares in X1 (= 55)
; Y0 = 1, Y1 = 5, Z0 = 0
00 X0 03 Y0 00 00
00 X1 03 Z0 00 00
; Loop body (0003): X1 = X1 + X0 * X0; X0 = X0 + 1
00 X1 03 X1 07 09 X0 01 X0 02
00 X0 03 X0 07 Y0
00 74 X0 Y1 03 00
00 00 20 X1 08 00
