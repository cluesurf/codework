! Immutable 4-octet byte sequence: ASCII 'PNG' + 0x0A
.section ".rodata"
magic:
    .ascii "PNG"
    .byte 0x0A
    .equ magic_len, . - magic

.section ".text"
.global read_magic_last_byte
read_magic_last_byte:
    sethi %hi(magic), %o1
    or %o1, %lo(magic), %o1
    ldub [%o1 + 3], %o2
    retl
    mov magic_len, %o0
