section .rodata
    magic db 'P', 'N', 'G', 0x0A
    magic_len equ $ - magic

section .text
    global read_magic_byte

; rdi = byte index (0..3); returns octet in eax and length (4) in edx
read_magic_byte:
    lea rsi, [rel magic]
    movzx eax, byte [rsi + rdi]
    mov edx, magic_len
    ret
