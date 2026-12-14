.section ".data"
score:
    .word 10

.section ".text"
.global update_score
update_score:
    sethi %hi(score), %o1
    or %o1, %lo(score), %o1
    ld [%o1], %o0
    add %o0, 15, %o0
    st %o0, [%o1]
    mov 40, %o0
    st %o0, [%o1]
    retl
    ld [%o1], %o0
