.syntax unified
.section .rodata
magic:
    .byte 'P', 'N', 'G', 0x0A
    .equ magic_len, . - magic
.text
.global read_magic_last
read_magic_last:
    ldr r1, =magic
    mov r0, #magic_len  @ 4 raw octets
    ldrb r2, [r1, #3]   @ 0x0A
    bx lr
