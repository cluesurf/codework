section .text
global inspect_bits
inspect_bits:
    popcnt eax, edi
    lzcnt  edx, edi
    mov    ecx, edi
    rol    ecx, 4
    ret
