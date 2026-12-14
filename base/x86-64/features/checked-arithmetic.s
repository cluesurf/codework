section .text
    global checked_add_u8

; dil = uint8_t a, sil = uint8_t b
; Returns sum (250 for 200+50) or -1 on unsigned 8-bit overflow (250+10)
checked_add_u8:
    mov al, dil
    add al, sil                 ; sets carry flag CF on overflow past 255
    jc .overflow
    movzx eax, al
    ret
.overflow:
    mov eax, -1
    ret
