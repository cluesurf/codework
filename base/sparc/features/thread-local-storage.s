.section ".tdata", "awT"
.align 4
.global tls_counter
tls_counter:
    .word 0

.section ".text"
! Access thread-local counter via SPARC thread pointer %g7
.global bump_tls_counter
bump_tls_counter:
    sethi %tle_hix22(tls_counter), %o1
    xor %o1, %tle_lox10(tls_counter), %o1
    add %g7, %o1, %o1
    ld [%o1], %o2
    add %o2, %o0, %o2
    st %o2, [%o1]
    retl
    mov %o2, %o0
