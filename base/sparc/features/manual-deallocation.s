.extern malloc
.extern free
.global sum_and_free
sum_and_free:
    save %sp, -96, %sp
    call malloc
    mov 16, %o0
    mov %o0, %l0
    mov 5,  %l2; st %l2, [%l0 + 0]
    mov 10, %l2; st %l2, [%l0 + 4]
    mov 15, %l2; st %l2, [%l0 + 8]
    mov 20, %l2; st %l2, [%l0 + 12]
    ld [%l0 + 0], %l1
    ld [%l0 + 4], %l2; add %l1, %l2, %l1
    ld [%l0 + 8], %l2; add %l1, %l2, %l1
    ld [%l0 + 12], %l2; add %l1, %l2, %l1
    call free
    mov %l0, %o0
    clr %l0
    ret
    restore %l1, 0, %o0
