.section .rodata
.globl embedded_version
embedded_version:
    .incbin "version.txt"
    .byte 0

.text
.globl get_version
get_version:
    lea embedded_version(%rip), %rax
    ret
