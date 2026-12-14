.syntax unified
.arm

.section .text
.globl _start
.type _start, %function
_start:
    bl hello_message
    mov r2, r1
    mov r1, r0
    mov r0, #1
    mov r7, #4
    svc #0

    mov r0, #0
    mov r7, #1
    svc #0
.size _start, .-_start
