.rodata
magic:
    .ascii "PNG"
    .byte 0x0A
    .equ magic_len, . - magic
.text
.global inspect_magic
// Returns length (4) in x0, first octet ('P') in w1, last (0x0A) in w2
inspect_magic:
    adr x3, magic
    mov x0, #magic_len
    ldrb w1, [x3, #0]
    ldrb w2, [x3, #3]
    ret
