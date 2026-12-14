; 4-byte raw sequence: ASCII 'P','N','G' followed by 0x0A
.equ MAGIC_LEN, 4
.section .rodata
magic:
    .byte 'P', 'N', 'G', 0x0A

.text
.global read_magic_byte
read_magic_byte:
    ldi r30, lo8(magic)
    ldi r31, hi8(magic)
    add r30, r24
    adc r31, r1
    lpm r24, Z
    ldi r22, MAGIC_LEN
    ret
