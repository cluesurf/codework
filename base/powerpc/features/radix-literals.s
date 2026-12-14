# Load 42 using binary, octal, and hexadecimal literals
.globl check_radix_42
check_radix_42:
    li 4, 0b101010
    li 5, 052
    li 6, 0x2A
    cmpw 4, 5
    bne 1f
    cmpw 5, 6
    bne 1f
    li 3, 42
    blr
1:
    li 3, 0
    blr
