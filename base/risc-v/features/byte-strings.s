.section .rodata
magic:
    .ascii "PNG"
    .byte 0x0A
.equ magic_len, . - magic

.section .text
.globl inspect_magic
inspect_magic:
    la t0, magic
    li a0, magic_len      # 4 bytes
    lbu a1, 0(t0)         # 0x50 ('P')
    lbu a2, 3(t0)         # 0x0A
    ret
