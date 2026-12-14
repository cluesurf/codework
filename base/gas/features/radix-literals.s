.text
.globl check_radix_literals
check_radix_literals:
    mov $0b101010, %rax
    mov $052, %rcx
    mov $0x2A, %rdx
    cmp %rcx, %rax
    jne .Lfail
    cmp %rdx, %rax
    jne .Lfail
    mov $1, %rax
    ret
.Lfail:
    xor %eax, %eax
    ret
