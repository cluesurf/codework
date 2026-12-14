! Reserve 4 uninitialized stack bytes without zeroing, then write [1,2,3,4]
.global sum_scratch_bytes
sum_scratch_bytes:
    save %sp, -104, %sp
    mov 1, %l0; stb %l0, [%fp - 4]
    mov 2, %l0; stb %l0, [%fp - 3]
    mov 3, %l0; stb %l0, [%fp - 2]
    mov 4, %l0; stb %l0, [%fp - 1]
    ldub [%fp - 4], %i0
    ldub [%fp - 3], %l0; add %i0, %l0, %i0
    ldub [%fp - 2], %l0; add %i0, %l0, %i0
    ldub [%fp - 1], %l0; add %i0, %l0, %i0
    ret
    restore
