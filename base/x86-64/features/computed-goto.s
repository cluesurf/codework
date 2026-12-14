section .rodata
    s_add db "add", 0
    s_sub db "sub", 0
    s_mul db "mul", 0
    jump_table dq L1, L2, L3

section .text
    global dispatch_opcode

; rdi = opcode (1, 2, or 3)
dispatch_opcode:
    lea rcx, [rel jump_table]
    jmp [rcx + rdi*8 - 8]
L1:
    lea rax, [rel s_add]
    ret
L2:
    lea rax, [rel s_sub]
    ret
L3:
    lea rax, [rel s_mul]
    ret
