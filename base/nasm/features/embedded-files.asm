section .rodata
version_bytes:
    incbin "version.txt"
version_len equ $ - version_bytes

section .text
global embedded_version
embedded_version:
    lea rax, [rel version_bytes]
    mov rdx, version_len
    ret
