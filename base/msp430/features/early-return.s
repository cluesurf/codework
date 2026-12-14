; first_even(R12 = ptr, R13 = len) -> first even int or -1
.section .text
.global first_even
first_even:
    tst.w r13
    jz not_found
scan_loop:
    mov.w @r12+, r14
    bit.w #1, r14
    jz found_even
    dec.w r13
    jnz scan_loop
not_found:
    mov.w #-1, r12
    ret
found_even:
    mov.w r14, r12             ; immediate early return
    ret
