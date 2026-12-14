section .data
    small   db 127            ; 1 byte (Int8)
    port    dw 65535          ; 2 bytes (UInt16)
    counter dq 1000000000000  ; 8 bytes (Int64)

section .text
width_sizes:
    mov eax, 1
    mov ecx, 2
    mov edx, 8
    ret
