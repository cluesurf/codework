BITS 64
section .text
global inspect_bits
inspect_bits:
    popcnt eax, edi
    lzcnt  ecx, edi
    mov    edx, edi
    rol    edx, 4
    ret
