.section .text
.globl write_via_pointer
write_via_pointer:
    addi sp, sp, -16
    li t0, 10
    sw t0, 0(sp)          # local count = 10
    mv t1, sp             # raw pointer ptr = &count
    li t2, 25
    sw t2, 0(t1)          # *ptr = 25
    lw a0, 0(sp)          # read back count -> 25
    addi sp, sp, 16
    ret
