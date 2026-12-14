; Exact IA-32 BCD decimal addition (0.10 + 0.20 = 0.30) and scaled 19.99 * 3
decimal_demo:
    mov al, 0x10            ; packed BCD 0.10
    add al, 0x20            ; packed BCD 0.20
    daa                     ; decimal adjust -> 0x30 (0.30 exact)
    cmp al, 0x30            ; exact equality with 0.30
    sete dl
    mov eax, 1999           ; 19.99 in exact decimal cents
    imul eax, 3             ; 5997 (59.97 exact)
    ret
