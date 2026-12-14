.section .text
.globl _start
.type _start, %function
_start:
    bl hello_message
    mov x2, x1
    mov x1, x0
    mov x0, #1
    mov x8, #64
    svc #0

    mov x0, #0
    mov x8, #93
    svc #0
.size _start, .-_start
