; Computes doubleValue(n) by multiplying the first argument by 2
doubleValue:
    mov rax, rdi
    add rax, rax            ; multiply n by 2 and return in rax
    ret
