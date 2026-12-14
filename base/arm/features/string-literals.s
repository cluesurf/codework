.syntax unified
.section .rodata
.global greeting
greeting:
    .ascii "Hello, \"world\"\n"
    .equ greeting_len, . - greeting
.text
.global greeting_ends_lf
greeting_ends_lf:
    ldr r1, =greeting
    ldrb r2, [r1, #(greeting_len - 1)]
    cmp r2, #0x0A
    moveq r0, #1
    movne r0, #0
    bx lr
