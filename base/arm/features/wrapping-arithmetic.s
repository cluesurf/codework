@ u8 wrapping: r0 = (250 + 10) mod 256 = 4, r1 = (2 - 5) mod 256 = 253
.syntax unified
.global wrap_u8
wrap_u8:
    mov r0, #250
    add r0, r0, #10
    uxtb r0, r0         @ 4
    mov r1, #2
    sub r1, r1, #5
    uxtb r1, r1         @ 253
    bx lr
