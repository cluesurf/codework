section .rodata
    op_add db "add", 0
    op_sub db "sub", 0
    op_mul db "mul", 0
    jump_table dd .l1, .l2, .l3

section .text
; dispatch(eax = opcode 1..3) -> eax = name pointer
dispatch:
    dec eax
    jmp dword [jump_table + eax * 4]
.l1:
    mov eax, op_add
    ret
.l2:
    mov eax, op_sub
    ret
.l3:
    mov eax, op_mul
    ret
