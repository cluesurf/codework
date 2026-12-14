section .text
    global wrapping_u8

; Returns u8(250 + 10) = 4 in eax and u8(2 - 5) = 253 in edx
wrapping_u8:
    mov al, 250
    add al, 10                  ; wraps modulo 256 -> 4
    mov dl, 2
    sub dl, 5                   ; wraps modulo 256 -> 253
    movzx eax, al
    movzx edx, dl
    ret
