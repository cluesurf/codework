.section .rodata
.ifdef _WIN32
sep_str:
    .asciz "\\"
.else
sep_str:
    .asciz "/"
.endif
.section .text
.globl platform_sep
platform_sep:
    larl %r2, sep_str
    br %r14
