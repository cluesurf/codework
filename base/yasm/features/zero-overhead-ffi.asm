BITS 64
extern hypot
section .rodata
val_a: dq 3.0
val_b: dq 4.0

section .text
global direct_hypot
direct_hypot:
    movsd xmm0, [rel val_a]
    movsd xmm1, [rel val_b]
    jmp hypot
