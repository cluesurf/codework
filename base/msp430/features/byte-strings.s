; Raw 4-byte sequence: ASCII 'P','N','G' plus 0x0A
.section .rodata
magic:
    .byte 'P', 'N', 'G', 0x0A
.equ MAGIC_LEN, . - magic

.section .text
.global inspect_magic
inspect_magic:
    mov.w #MAGIC_LEN, r12      ; length = 4
    mov.b &magic, r13          ; 0x50 ('P')
    mov.b &(magic + 3), r14    ; 0x0A
    ret
