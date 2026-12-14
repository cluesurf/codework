BITS 64
section .rodata
s_add: db "add", 0
s_sub: db "sub", 0
s_mul: db "mul", 0
jump_table: dq dispatch.l1, dispatch.l2, dispatch.l3

section .text
global dispatch
dispatch:
    dec rdi
    lea rax, [rel jump_table]
    jmp [rax + rdi*8]
.l1:
    lea rax, [rel s_add]
    ret
.l2:
    lea rax, [rel s_sub]
    ret
.l3:
    lea rax, [rel s_mul]
    ret
