section .rodata
s_add: db "add", 0
s_sub: db "sub", 0
s_mul: db "mul", 0
jump_table: dq op_add, op_sub, op_mul

section .text
global dispatch_opcode
dispatch_opcode:
    lea rcx, [rel jump_table]
    jmp [rcx + rdi*8 - 8]
op_add:
    lea rax, [rel s_add]
    ret
op_sub:
    lea rax, [rel s_sub]
    ret
op_mul:
    lea rax, [rel s_mul]
    ret
