.section .text
.extern abs
.globl call_libc_abs
call_libc_abs:
    addi sp, sp, -16
    sd ra, 8(sp)
    sd s0, 0(sp)
    li a0, -42
    call abs              # resolves libc abs(-42) -> 42
    mv s0, a0
    li a0, 17
    call abs              # resolves libc abs(17) -> 17
    mv a1, a0
    mv a0, s0
    ld s0, 0(sp)
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
