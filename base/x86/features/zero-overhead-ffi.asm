extern hypot

section .rodata
    leg_a dq 3.0
    leg_b dq 4.0

section .text
call_hypot_direct:
    push dword [leg_b + 4]
    push dword [leg_b]
    push dword [leg_a + 4]
    push dword [leg_a]
    call hypot              ; direct C call, result 5.0 in st0
    add esp, 16
    ret
