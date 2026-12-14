.set noreorder
.section .tbss, "awT", @nobits
.balign 4
tls_counter:
    .word 0

.section .text
.globl increment_tls
increment_tls:
    rdhwr $v1, $29                       # hardware TLS pointer
    lui $t0, %tprel_hi(tls_counter)
    addu $t0, $t0, $v1
    addiu $t0, $t0, %tprel_lo(tls_counter)
    lw $t1, 0($t0)
    addu $t1, $t1, $a0                   # add 3 or 7 per thread
    sw $t1, 0($t0)
    jr $ra
    move $v0, $t1
