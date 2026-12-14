section .rodata
    letter dd 'A'               ; Unicode scalar U+0041 (65)
    omega  dd __utf32__('Ω')    ; Unicode scalar U+03A9 (937)

section .text
    global load_code_points

; Writes code points of 'A' and 'Ω' to [rdi] and [rsi]
load_code_points:
    mov eax, [rel letter]
    mov [rdi], eax
    mov edx, [rel omega]
    mov [rsi], edx
    ret
