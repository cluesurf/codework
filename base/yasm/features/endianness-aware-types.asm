BITS 64
section .bss
network_port: resb 2

section .text
global store_big_endian_port
store_big_endian_port:
    mov ax, 0x1F90
    xchg al, ah
    mov word [rel network_port], ax
    movzx eax, byte [rel network_port]
    movzx edx, byte [rel network_port + 1]
    ret
