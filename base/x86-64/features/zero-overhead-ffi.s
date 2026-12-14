extern hypot

section .rodata
    three dq 3.0
    four  dq 4.0

section .text
    global call_hypot_direct

; Direct call to C hypot(3.0, 4.0) -> 5.0 with zero wrappers
call_hypot_direct:
    movsd xmm0, [rel three]
    movsd xmm1, [rel four]
    jmp hypot wrt ..plt
