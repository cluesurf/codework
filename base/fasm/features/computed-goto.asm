format ELF64
public dispatch_opcode

section '.rodata'
str_add    db 'add', 0
str_sub    db 'sub', 0
str_mul    db 'mul', 0
jump_table dq dispatch_opcode.l1, dispatch_opcode.l2, dispatch_opcode.l3

section '.text' executable
; rdi = opcode in 1..3 -> direct indexed jump to label
dispatch_opcode:
    lea rcx, [jump_table]
    jmp qword [rcx + rdi * 8 - 8]
.l1:
    lea rax, [str_add]
    ret
.l2:
    lea rax, [str_sub]
    ret
.l3:
    lea rax, [str_mul]
    ret
