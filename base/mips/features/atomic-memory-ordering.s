.set noreorder
.section .text
.globl publish_payload
publish_payload:
    li $t0, 42
    sw $t0, 0($a0)         # payload = 42
    sync                   # release barrier
retry_store:
    ll $t1, 0($a1)
    li $t2, 1
    sc $t2, 0($a1)
    beq $t2, $zero, retry_store
    nop
    jr $ra
    nop

.globl consume_payload
consume_payload:
spin:
    lw $t0, 0($a1)
    beq $t0, $zero, spin
    nop
    sync                   # acquire barrier
    lw $v0, 0($a0)         # guaranteed to read 42
    jr $ra
    nop
