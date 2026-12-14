.section .text
.globl check_radix_literals
check_radix_literals:
    li t0, 0b101010       # binary 42
    li t1, 052            # octal 42
    li t2, 0x2A           # hexadecimal 42
    bne t0, t1, .Ldiff
    bne t1, t2, .Ldiff
    li a0, 1
    ret
.Ldiff:
    li a0, 0
    ret
