format ELF64
public inspect_bits

section '.text' executable
; edi = 0x000000F5 -> eax = popcount (6), ecx = clz (24), edx = rol4 (0x00000F50)
inspect_bits:
    popcnt eax, edi
    lzcnt  ecx, edi
    mov    edx, edi
    rol    edx, 4
    ret
