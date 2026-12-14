section .bss
    network_port resw 1

section .text
store_be16:
    mov ax, 0x1F90          ; 8080 host order
    xchg al, ah             ; convert to big-endian
    mov [network_port], ax
    movzx eax, byte [network_port + 0] ; 0x1F
    movzx edx, byte [network_port + 1] ; 0x90
    ret
