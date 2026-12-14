section .bss
    network_header_port resw 1

section .text
    global write_be_port

; Stores 0x1F90 (8080) as big-endian bytes [0x1F, 0x90]
write_be_port:
    mov ax, 0x1F90
    rol ax, 8                           ; swap bytes to big-endian
    mov [rel network_header_port], ax
    movzx eax, byte [rel network_header_port]
    movzx edx, byte [rel network_header_port + 1]
    ret
