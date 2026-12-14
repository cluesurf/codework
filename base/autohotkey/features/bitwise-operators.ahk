#Requires AutoHotkey v2.0

maskA := 0xC ; 0b1100 (12)
maskB := 0xA ; 0b1010 (10)

bitAnd := maskA & maskB      ; 8  (0b1000)
bitOr := maskA | maskB       ; 14 (0b1110)
bitXor := maskA ^ maskB      ; 6  (0b0110)
bitNot := ~maskA & 0xF       ; 3  (0b0011)
