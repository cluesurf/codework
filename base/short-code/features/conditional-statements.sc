; Branch on sign of N (Y0) compared against zero (Z0)
; Jump to 0004 if Y0 > 0, jump to 0006 if Y0 = 0
00 73 Y0 Z0 04 00
00 72 Y0 Z0 06 00
; Negative branch: emit neg tag (Y3) and stop
00 00 20 Y3 08 00
; Positive branch (0004): emit pos tag (Y1) and stop
00 00 20 Y1 08 00
; Zero branch (0006): emit zero tag (Y2) and stop
00 00 20 Y2 08 00
