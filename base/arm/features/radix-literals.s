.syntax unified
.global verify_radix
verify_radix:
    mov r1, #0b101010   @ binary 42
    mov r2, #052        @ octal 42
    mov r3, #0x2A       @ hexadecimal 42
    cmp r1, r2
    cmpeq r2, r3
    moveq r0, #1
    movne r0, #0
    bx lr
