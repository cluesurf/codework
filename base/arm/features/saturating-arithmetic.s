@ Hardware unsigned 8-bit saturating add (250 +| 20 = 255) and sub (5 -| 12 = 0)
.syntax unified
.arch armv7-a
.global sat_u8
sat_u8:
    mov r1, #250
    mov r2, #20
    uqadd8 r0, r1, r2   @ clamps to 255
    mov r1, #5
    mov r2, #12
    uqsub8 r1, r1, r2   @ clamps to 0
    bx lr
