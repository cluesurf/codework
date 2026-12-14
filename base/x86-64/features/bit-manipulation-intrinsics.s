section .text
    global inspectBits

; edi = uint32_t value (0x000000F5), rsi = uint32_t out[3]
; Writes popcount=6, leadingZeros=24, rol4=0x00000F50
inspectBits:
    popcnt eax, edi
    mov [rsi + 0], eax
    lzcnt ecx, edi
    mov [rsi + 4], ecx
    mov edx, edi
    rol edx, 4
    mov [rsi + 8], edx
    ret
