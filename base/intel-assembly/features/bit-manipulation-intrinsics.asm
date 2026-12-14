; edi = value (0x000000F5) -> eax=popcnt(6), ecx=lzcnt(24), edx=rol4(0xF50)
inspectBits:
    popcnt eax, edi                 ; set bit count => 6
    lzcnt  ecx, edi                 ; leading zeros => 24
    mov    edx, edi
    rol    edx, 4                   ; rotate left by 4 => 0x00000F50
    ret
