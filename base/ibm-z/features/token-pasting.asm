.macro DECLARE_COUNTER name
.section .data
counter_\name:
    .quad 0
.endm

DECLARE_COUNTER hits

.section .text
.globl recordHit
recordHit:
    larl %r1, counter_hits
    lg %r2, 0(%r1)
    aghi %r2, 1
    stg %r2, 0(%r1)
    br %r14
