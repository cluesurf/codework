.section .rodata
.ifdef WINDOWS
sep_str:
    .asciz "\\"
.else
sep_str:
    .asciz "/"
.endif

.text
.globl platform_sep
platform_sep:
    lea sep_str(%rip), %rax
    ret
