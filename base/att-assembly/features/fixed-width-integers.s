.section .data
small:
    .byte 127                   # 1-byte Int8
port:
    .word 65535                 # 2-byte UInt16
counter:
    .quad 1000000000000         # 8-byte Int64

.section .text
.globl load_fixed_widths
load_fixed_widths:
    movsbl small(%rip), %eax
    movzwl port(%rip), %ecx
    movq counter(%rip), %rdx
    ret
