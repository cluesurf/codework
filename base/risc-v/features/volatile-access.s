.section .text
.globl pulse_status_register
pulse_status_register:
    li t0, 0x1
    sw t0, 0(a0)          # volatile write 0x1
    fence ow, ow
    li t1, 0x2
    sw t1, 0(a0)          # volatile write 0x2
    fence ow, ir
    lw t2, 0(a0)          # first volatile read
    fence ir, ir
    lw a1, 0(a0)          # second volatile read
    mv a0, t2
    ret
