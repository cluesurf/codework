.macro max_value dst, a, b
    mov \a, \dst
    cmp \b, \dst
    jge 1f
    mov \b, \dst
1:
.endm

.text
.globl test_max_macro
test_max_macro:
    max_value %rax, $10, $25
    max_value %rdx, $(3 + 4), $6
    ret
