.text
.globl positive_ratio
positive_ratio:
    cmp $0, %rsi
    jg .Lok
    ud2
.Lok:
    mov %rdi, %rax
    cqo
    idiv %rsi
    ret
