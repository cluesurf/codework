.set noreorder
.section .rodata
magic:
    .ascii "PNG"
    .byte 0x0A
.equ magic_len, . - magic

.section .text
.globl inspect_magic
inspect_magic:
    la $t0, magic
    li $v0, magic_len      # 4 raw octets
    lbu $v1, 3($t0)        # 0x0A
    jr $ra
    nop
