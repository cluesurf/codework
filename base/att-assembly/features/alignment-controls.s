.section .bss
.balign 64
.globl cache_line_counter
cache_line_counter:
    .space 8

.section .text
.globl check_alignment
check_alignment:
    movq $64, %rax              # declared alignment = 64
    leaq cache_line_counter(%rip), %rdx
    andq $63, %rdx              # address % 64 == 0
    ret
