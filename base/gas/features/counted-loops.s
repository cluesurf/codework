.text
.globl sum_of_squares
sum_of_squares:
    xor %eax, %eax
    mov $1, %rcx
.Lloop:
    mov %rcx, %rdx
    imul %rcx, %rdx
    add %rdx, %rax
    inc %rcx
    cmp $5, %rcx
    jle .Lloop
    ret
