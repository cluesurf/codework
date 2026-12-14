BITS 64
section .rodata
version_bytes:
    incbin "version.txt"
version_end:
version_len equ version_end - version_bytes

section .text
global get_embedded_version
get_embedded_version:
    lea rax, [rel version_bytes]
    mov rdx, version_len
    ret
