BITS 64
section .text
global positive_ratio
positive_ratio:
    test rsi, rsi
    jle .assert_fail
    mov rax, rdi
    cqo
    idiv rsi
    ret
.assert_fail:
    ud2
