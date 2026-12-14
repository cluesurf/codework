extern hypot

section .rodata
leg_a: dq 3.0
leg_b: dq 4.0

section .text
global call_hypot
call_hypot:
    movsd xmm0, [rel leg_a]
    movsd xmm1, [rel leg_b]
    jmp hypot
