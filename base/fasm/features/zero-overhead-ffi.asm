format ELF64
extrn hypot
public diagonal_length

section '.rodata' align 8
leg_a dq 3.0
leg_b dq 4.0

section '.text' executable
diagonal_length:
    movsd xmm0, qword [leg_a]
    movsd xmm1, qword [leg_b]
    jmp hypot                       ; direct zero-overhead call -> 5.0 in xmm0
