format ELF64
public wrapping_u8

section '.text' executable
wrapping_u8:
    mov al, 250
    add al, 10                      ; wraps modulo 256 -> 4
    movzx eax, al
    mov dl, 2
    sub dl, 5                       ; wraps modulo 256 -> 253
    movzx edx, dl
    ret
