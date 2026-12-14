; Infix operators sit between left and right operands (01=*, 04=/, 05=-)
; Check whether 12 (Y2) is divisible by 3 (Y1): X0 = Y2 - (Y2 / Y1) * Y1
00 X1 03 Y2 04 Y1
00 X0 03 Y2 05 09 X1 01 Y1 02
; X0 = 0 confirms 3 divides 12
00 00 20 X0 08 00
