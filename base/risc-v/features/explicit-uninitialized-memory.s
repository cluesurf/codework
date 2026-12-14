.section .text
.globl fill_scratch_sum
fill_scratch_sum:
    addi sp, sp, -16      # uninitialized 4-byte scratch buffer on stack
    li t0, 1
    sb t0, 0(sp)
    li t0, 2
    sb t0, 1(sp)
    li t0, 3
    sb t0, 2(sp)
    li t0, 4
    sb t0, 3(sp)
    lbu a0, 0(sp)
    lbu t0, 1(sp)
    add a0, a0, t0
    lbu t0, 2(sp)
    add a0, a0, t0
    lbu t0, 3(sp)
    add a0, a0, t0        # sum == 10
    addi sp, sp, 16
    ret
