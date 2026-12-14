.macro define_first_or_default suffix, load_ins
.globl first_or_default_\suffix
first_or_default_\suffix:
    test %rsi, %rsi
    jz 1f
    \load_ins (%rdi), %rax
    ret
1:
    mov %rdx, %rax
    ret
.endm

.text
define_first_or_default i64, movq
define_first_or_default str, movq
