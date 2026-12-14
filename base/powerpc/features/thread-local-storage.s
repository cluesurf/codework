.section .tdata, "awT"
.p2align 2
.globl tls_counter
tls_counter:
    .long 0

.section .text
# Increment thread-local counter via thread pointer r13
.globl bump_tls_counter
bump_tls_counter:
    addis 4, 13, tls_counter@tprel@ha
    addi 4, 4, tls_counter@tprel@l
    lwz 5, 0(4)
    add 5, 5, 3
    stw 5, 0(4)
    mr 3, 5
    blr
