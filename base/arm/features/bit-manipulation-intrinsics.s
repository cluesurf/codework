@ Hardware CLZ, ROR (rotate-left by 4 == ror #28), and bit-count on 0x000000F5
.syntax unified
.global inspect_bits
inspect_bits:
    clz r1, r0          @ leadingZeros(0x000000F5) = 24
    ror r2, r0, #28     @ rotateLeft(0x000000F5, 4) = 0x00000F50
    mov r3, #0
.pop_loop:
    cmp r0, #0
    beq .pop_done
    sub r12, r0, #1
    and r0, r0, r12
    add r3, r3, #1
    b .pop_loop
.pop_done:
    mov r0, r3          @ popcount = 6
    bx lr
