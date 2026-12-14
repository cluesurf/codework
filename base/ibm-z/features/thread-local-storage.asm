.section .tdata,"awT",@progbits
.globl tls_counter
tls_counter:
    .quad 0
.section .text
.globl incrementTls
incrementTls:
    ear %r1, %a0         # High 32 bits of thread pointer
    sllg %r1, %r1, 32
    ear %r1, %a1         # Low 32 bits of thread pointer
    larl %r3, .Loff
    agf %r1, 0(%r3)
.Lloop:
    lg %r0, 0(%r1)
    aghi %r0, 1
    stg %r0, 0(%r1)
    brctg %r2, .Lloop
    lg %r2, 0(%r1)
    br %r14
.Loff:
    .long tls_counter@ntpoff
