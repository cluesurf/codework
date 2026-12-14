BITS 64
section .data
small:   db 127
port:    dw 65535
counter: dq 1000000000000

section .text
global byte_sizes
byte_sizes:
    mov eax, 1
    mov edx, 2
    mov ecx, 8
    ret
