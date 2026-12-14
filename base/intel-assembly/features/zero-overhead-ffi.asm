extern hypot

section .rodata
    val_three dq 3.0
    val_four  dq 4.0

section .text
call_hypot_direct:
    movsd xmm0, qword ptr [rel val_three]
    movsd xmm1, qword ptr [rel val_four]
    jmp hypot                       ; direct tail call to C hypot => 5.0
