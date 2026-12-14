; Branchless clampPositive(x) using AVR predicated skip instruction sbrc
.text
.global clampPositive
clampPositive:
    sbrc r24, 7         ; skip clr if sign bit is 0 (x >= 0)
    clr  r24            ; executed only when x < 0
    ret
