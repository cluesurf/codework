section .rodata
    str_add db "add", 0
    str_sub db "sub", 0
    str_mul db "mul", 0
    jump_table dq L1, L2, L3

section .text
; rdi = opcode (1, 2, or 3)
dispatch_opcode:
    lea rax, [rel jump_table]
    jmp qword ptr [rax + rdi*8 - 8] ; single indexed indirect jump
L1:
    lea rax, [rel str_add]
    ret
L2:
    lea rax, [rel str_sub]
    ret
L3:
    lea rax, [rel str_mul]
    ret
