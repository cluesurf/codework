.syntax unified
.arm

.section .bss
.align 4
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, %function
_start:
    ldr r0, =sieve_flags
    ldr r1, =1000
    bl prime_sieve
    mov r8, r0

    ldr r4, =output_buffer
    add r4, r4, #31
    mov r5, #10
    strb r5, [r4]
    mov r6, #1
.Lformat_loop:
    mov r3, #0
.Ldiv_loop:
    cmp r0, #10
    blo .Ldiv_done
    sub r0, r0, #10
    add r3, r3, #1
    b .Ldiv_loop
.Ldiv_done:
    add r0, r0, #48
    sub r4, r4, #1
    strb r0, [r4]
    add r6, r6, #1
    mov r0, r3
    cmp r0, #0
    bne .Lformat_loop

    mov r0, #1
    mov r1, r4
    mov r2, r6
    mov r7, #4
    svc #0

    ldr r1, =168
    cmp r8, r1
    mov r0, #0
    movne r0, #1
    mov r7, #1
    svc #0
.size _start, .-_start
