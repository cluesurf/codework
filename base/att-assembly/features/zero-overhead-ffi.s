.section .rodata
side_a: .double 3.0
side_b: .double 4.0

.section .text
.extern hypot
.globl direct_hypot
direct_hypot:
    movsd side_a(%rip), %xmm0
    movsd side_b(%rip), %xmm1
    jmp hypot@PLT               # direct tail call to C hypot -> 5.0
