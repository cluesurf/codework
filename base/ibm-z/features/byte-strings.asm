.section .rodata
magic:
    .byte 'P', 'N', 'G', 0x0A
    .equ magic_len, . - magic
.section .text
.globl inspectMagic
inspectMagic:
    larl %r1, magic
    lghi %r2, magic_len  # Byte count = 4
    llgc %r3, 0(%r1)     # 0x50 ('P')
    llgc %r4, 3(%r1)     # 0x0A
    br %r14
