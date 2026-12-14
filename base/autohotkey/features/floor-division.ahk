#Requires AutoHotkey v2.0

posFloor := Floor(7 / 2)  ; 3
negFloor := Floor(-7 / 2) ; -4 (rounds toward negative infinity)
negTrunc := -7 // 2       ; -3 (integer division truncates toward zero)
