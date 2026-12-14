# Raw 4-octet byte sequence: ASCII 'PNG' followed by 0x0A
.section .rodata
magic:
    .ascii "PNG"
    .byte 0x0A
    .equ magic_len, . - magic

.section .text
.globl read_magic_last_byte
read_magic_last_byte:
    lis 4, magic@ha
    addi 4, 4, magic@l
    li 3, magic_len
    lbz 5, 3(4)
    blr
