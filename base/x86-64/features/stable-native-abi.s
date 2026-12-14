section .text
    global luminance

; Stable SysV AMD64 ABI: Color { uint8_t red, green, blue } in edi
; luminance(Color(128, 128, 128)) returns 128
luminance:
    movzx eax, dil              ; red
    imul eax, eax, 77
    mov ecx, edi
    shr ecx, 8
    and ecx, 0xFF               ; green
    imul ecx, ecx, 150
    add eax, ecx
    mov ecx, edi
    shr ecx, 16
    and ecx, 0xFF               ; blue
    imul ecx, ecx, 29
    add eax, ecx
    shr eax, 8
    ret
