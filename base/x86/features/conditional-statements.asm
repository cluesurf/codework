section .rodata
    s_pos  db "pos", 0
    s_zero db "zero", 0
    s_neg  db "neg", 0

section .text
; record_sign(eax = n, edi = log_slot)
record_sign:
    cmp eax, 0
    jg .positive
    jl .negative
    mov dword [edi], s_zero
    jmp .done
.positive:
    mov dword [edi], s_pos
    jmp .done
.negative:
    mov dword [edi], s_neg
.done:
    ret
