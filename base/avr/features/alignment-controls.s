; Align 64-bit CacheLineCounter on a 64-byte boundary
.data
.balign 64
.global CacheLineCounter
CacheLineCounter:
    .space 8

.text
.global check_align64
check_align64:
    ldi r24, lo8(CacheLineCounter)
    andi r24, 63        ; address mod 64 == 0
    ret
