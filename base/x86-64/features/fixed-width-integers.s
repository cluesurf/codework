section .data
    small   db 127              ; Int8   (1 byte)
    port    dw 65535            ; UInt16 (2 bytes)
    counter dq 1000000000000    ; Int64  (8 bytes)

section .text
    global load_fixed_widths

; Loads exact-width values and reports byte sizes (1, 2, 8)
load_fixed_widths:
    movzx eax, byte [rel small]
    movzx ecx, word [rel port]
    mov r8, [rel counter]
    mov qword [rdi], 1
    mov qword [rsi], 2
    mov qword [rdx], 8
    ret
