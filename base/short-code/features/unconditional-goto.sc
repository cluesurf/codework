; Transfer to shared cleanup at 0006 if ok1 (Y0) or ok2 (Y1) is zero
00 72 Y0 00 06 00
00 72 Y1 00 06 00
00 X0 03 Y2 00 00
; Unconditional jump to cleanup 0006
00 71 00 00 06 00
; 0006: shared cleanup and stop
00 X1 03 Z0 08 00
