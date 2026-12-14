@ Store 0x1F90 (8080) as big-endian bytes [0x1F, 0x90] using REV16
.syntax unified
.global write_be_port
write_be_port:
    movw r1, #0x1F90
    rev16 r1, r1        @ swap to big-endian network byte order
    strh r1, [r0]       @ writes [0x1F, 0x90] into NetworkHeader.port
    ldrb r2, [r0, #0]   @ 0x1F
    ldrb r3, [r0, #1]   @ 0x90
    bx lr
