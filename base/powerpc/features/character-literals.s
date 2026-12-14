# Bind single character literals 'A' (65) and 'Ω' (U+03A9 = 937)
.section .rodata
letter:
    .long 'A'
omega:
    .long 0x03A9

.section .text
.globl read_code_points
read_code_points:
    li 3, 'A'
    li 4, 0x03A9
    blr
