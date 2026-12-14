.extern hypot

.section .rodata
val_a: .double 3.0
val_b: .double 4.0

.text
.globl call_hypot_direct
call_hypot_direct:
    movsd val_a(%rip), %xmm0
    movsd val_b(%rip), %xmm1
    jmp hypot@PLT
