.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    stmg %r6, %r7, 48(%r15)

    clgfi %r3, 2
    jl .Lreturn_zero

    mvi 0(%r2), 0
    mvi 1(%r2), 0
    lghi %r4, 2
    lghi %r5, 1
.Lfill_loop:
    stc %r5, 0(%r4,%r2)
    aghi %r4, 1
    clgr %r4, %r3
    jnh .Lfill_loop

    lghi %r4, 2
.Louter_loop:
    lgr %r5, %r4
    msgr %r5, %r4
    clgr %r5, %r3
    jh .Lcount_init
    llgc %r6, 0(%r4,%r2)
    ltgr %r6, %r6
    jz .Lnext_prime
    lgr %r6, %r5
    lghi %r7, 0
.Lmark_loop:
    stc %r7, 0(%r6,%r2)
    agr %r6, %r4
    clgr %r6, %r3
    jnh .Lmark_loop
.Lnext_prime:
    aghi %r4, 1
    j .Louter_loop

.Lcount_init:
    lghi %r0, 0
    lghi %r4, 2
.Lcount_loop:
    llgc %r5, 0(%r4,%r2)
    agr %r0, %r5
    aghi %r4, 1
    clgr %r4, %r3
    jnh .Lcount_loop

    lgr %r2, %r0
    lmg %r6, %r7, 48(%r15)
    br %r14

.Lreturn_zero:
    lghi %r2, 0
    lmg %r6, %r7, 48(%r15)
    br %r14
.size prime_sieve, .-prime_sieve
