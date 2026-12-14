.section .text
.extern malloc
.extern free
.globl sum_and_free
sum_and_free:
    addi sp, sp, -32
    sd ra, 24(sp)
    sd s0, 16(sp)
    sd s1, 8(sp)
    li a0, 16
    call malloc
    mv s0, a0             # heap block for [5, 10, 15, 20]
    li t0, 5
    sw t0, 0(s0)
    li t1, 10
    sw t1, 4(s0)
    li t2, 15
    sw t2, 8(s0)
    li t3, 20
    sw t3, 12(s0)
    add s1, t0, t1
    add s1, s1, t2
    add s1, s1, t3        # sum == 50
    mv a0, s0
    call free             # release heap block
    mv s0, zero           # clear pointer to null
    mv a0, s1
    ld s1, 8(sp)
    ld s0, 16(sp)
    ld ra, 24(sp)
    addi sp, sp, 32
    ret
