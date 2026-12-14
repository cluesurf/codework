; inspect_bits(edi = 0x000000F5) -> eax=popcnt(6), ebx=clz(24), ecx=rol4(0xF50)
inspect_bits:
    popcnt eax, edi
    bsr ebx, edi
    xor ebx, 31
    mov ecx, edi
    rol ecx, 4
    ret
