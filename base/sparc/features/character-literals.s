! Bind character literals 'A' (65) and 'Ω' (U+03A9 = 937)
.section ".rodata"
letter:
    .word 'A'
omega:
    .word 0x03A9

.section ".text"
.global read_code_points
read_code_points:
    mov 'A', %o0
    retl
    mov 0x03A9, %o1
