section .data
net_port: db 0x1F, 0x90

section .text
global store_be_port
store_be_port:
    mov ax, 8080
    rol ax, 8
    mov [rel net_port], ax
    movzx eax, byte [rel net_port]
    movzx edx, byte [rel net_port + 1]
    ret
