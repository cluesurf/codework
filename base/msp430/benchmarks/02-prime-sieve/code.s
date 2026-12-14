.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    push.w r10
    push.w r9
    push.w r8

    cmp.w #2, r13
    jlo .Lreturn_zero

    mov.b #0, 0(r12)
    mov.b #0, 1(r12)
    mov.w #2, r14
.Lfill_loop:
    mov.w r12, r15
    add.w r14, r15
    mov.b #1, 0(r15)
    inc.w r14
    cmp.w r14, r13
    jhs .Lfill_loop

    mov.w #2, r14
.Louter_loop:
    clr.w r10
    mov.w r14, r9
.Lsquare_loop:
    add.w r14, r10
    dec.w r9
    jnz .Lsquare_loop

    cmp.w r10, r13
    jlo .Lcount_init

    mov.w r12, r15
    add.w r14, r15
    tst.b 0(r15)
    jz .Lnext_prime

.Lmark_loop:
    mov.w r12, r15
    add.w r10, r15
    mov.b #0, 0(r15)
    add.w r14, r10
    cmp.w r10, r13
    jhs .Lmark_loop

.Lnext_prime:
    inc.w r14
    jmp .Louter_loop

.Lcount_init:
    clr.w r8
    mov.w #2, r14
.Lcount_loop:
    mov.w r12, r15
    add.w r14, r15
    mov.b 0(r15), r9
    add.w r9, r8
    inc.w r14
    cmp.w r14, r13
    jhs .Lcount_loop

    mov.w r8, r12
    jmp .Ldone

.Lreturn_zero:
    clr.w r12
.Ldone:
    pop.w r8
    pop.w r9
    pop.w r10
    ret
.size prime_sieve, .-prime_sieve
