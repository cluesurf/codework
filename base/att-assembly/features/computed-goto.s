.section .rodata
str_add: .asciz "add"
str_sub: .asciz "sub"
str_mul: .asciz "mul"
.Ljump_table:
    .quad .L1, .L2, .L3

.section .text
.globl dispatch_opcode
dispatch_opcode:
    decq %rdi                   # map 1..3 to 0..2
    leaq .Ljump_table(%rip), %rcx
    jmp *(%rcx,%rdi,8)
.L1:
    leaq str_add(%rip), %rax
    ret
.L2:
    leaq str_sub(%rip), %rax
    ret
.L3:
    leaq str_mul(%rip), %rax
    ret
