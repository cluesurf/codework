.section .rodata
s_add: .asciz "add"
s_sub: .asciz "sub"
s_mul: .asciz "mul"
.Ljump_table:
    .quad .Ladd, .Lsub, .Lmul

.text
.globl dispatch_opcode
dispatch_opcode:
    dec %rdi
    lea .Ljump_table(%rip), %rax
    jmp *(%rax,%rdi,8)
.Ladd:
    lea s_add(%rip), %rax
    ret
.Lsub:
    lea s_sub(%rip), %rax
    ret
.Lmul:
    lea s_mul(%rip), %rax
    ret
