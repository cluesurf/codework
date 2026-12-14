# Allocate 4 uninitialized stack bytes without zero-fill, then write [1,2,3,4]
.globl sum_scratch_bytes
sum_scratch_bytes:
    stdu 1, -32(1)
    li 4, 1; stb 4, 16(1)
    li 4, 2; stb 4, 17(1)
    li 4, 3; stb 4, 18(1)
    li 4, 4; stb 4, 19(1)
    lbz 3, 16(1)
    lbz 4, 17(1); add 3, 3, 4
    lbz 4, 18(1); add 3, 3, 4
    lbz 4, 19(1); add 3, 3, 4
    addi 1, 1, 32
    blr
