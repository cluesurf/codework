.section .tbss, "awT", @nobits
.balign 4
tls_counter:
    .word 0

.section .text
.globl increment_tls
increment_tls:
    lui t0, %tprel_hi(tls_counter)
    add t0, t0, tp, %tprel_add(tls_counter)
    addi t0, t0, %tprel_lo(tls_counter)
    lw t1, 0(t0)
    addw t1, t1, a0       # increment thread-local counter by a0 (3 or 7)
    sw t1, 0(t0)
    mv a0, t1
    ret
