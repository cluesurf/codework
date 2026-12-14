section .bss
NetworkHeader:
    port resw 1                     ; big-endian 16-bit network port

section .text
store_big_endian_port:
    mov ax, 0x1F90                  ; host order 8080
    rol ax, 8                       ; convert to big-endian byte order
    mov word ptr [rel port], ax     ; stores raw bytes [0x1F, 0x90]
    movzx eax, byte ptr [rel port]      ; byte0 = 0x1F
    movzx edx, byte ptr [rel port + 1]  ; byte1 = 0x90
    ret
