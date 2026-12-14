; X0 = score; Y0 = 10, Y1 = 15, Y2 = 40
; score = 10
00 X0 03 Y0 00 00
; score = score + 15 (07 = +)
00 X0 03 X0 07 Y1
; score = 40
00 X0 03 Y2 00 00
; Print score (40) and stop
00 00 20 X0 08 00
