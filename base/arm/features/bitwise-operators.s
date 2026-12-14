@ maskA = 0b1100, maskB = 0b1010 -> r0=AND(8), r1=OR(14), r2=XOR(6), r3=NOT4(3)
.syntax unified
.global bitwise_demo
bitwise_demo:
    mov r12, #0b1100
    mov r3, #0b1010
    and r0, r12, r3     @ 0b1000 (8)
    orr r1, r12, r3     @ 0b1110 (14)
    eor r2, r12, r3     @ 0b0110 (6)
    mvn r3, r12
    and r3, r3, #0b1111 @ 0b0011 (3)
    bx lr
