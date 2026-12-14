! Write 25 through a raw pointer to local stack integer count = 10
.global mutate_via_pointer
mutate_via_pointer:
    save %sp, -104, %sp
    mov 10, %l0
    st %l0, [%fp - 4]
    add %fp, -4, %l1
    mov 25, %l2
    st %l2, [%l1]
    ld [%fp - 4], %i0
    ret
    restore
