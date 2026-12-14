.section .data
score:
    .quad 10
.section .text
.globl updateScore
updateScore:
    larl %r1, score
    lg %r2, 0(%r1)
    aghi %r2, 15
    stg %r2, 0(%r1)
    lghi %r2, 40
    stg %r2, 0(%r1)
    lg %r2, 0(%r1)
    br %r14
