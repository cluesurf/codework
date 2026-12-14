# Modify local stack integer count = 10 to 25 through raw pointer
.globl mutate_via_pointer
mutate_via_pointer:
    stdu 1, -32(1)
    li 4, 10
    stw 4, 16(1)
    addi 5, 1, 16
    li 6, 25
    stw 6, 0(5)
    lwz 3, 16(1)
    addi 1, 1, 32
    blr
