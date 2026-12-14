.section .text
.globl prime_sieve
.type prime_sieve, #function
prime_sieve:
    save %sp, -176, %sp
    cmp %i1, 2
    blu %xcc, .Ldone
    mov 0, %l0

    stb %g0, [%i0 + 0]
    stb %g0, [%i0 + 1]
    mov 1, %l1
    mov 2, %l2
.Lfill_loop:
    stb %l1, [%i0 + %l2]
    inc %l2
    cmp %l2, %i1
    bleu %xcc, .Lfill_loop
    nop

    mov 2, %l2
.Louter_loop:
    mulx %l2, %l2, %l3
    cmp %l3, %i1
    bgu %xcc, .Lcount_init
    nop
    ldub [%i0 + %l2], %l4
    brz %l4, .Lnext_prime
    nop
    mov %l3, %l4
.Lmark_loop:
    stb %g0, [%i0 + %l4]
    add %l4, %l2, %l4
    cmp %l4, %i1
    bleu %xcc, .Lmark_loop
    nop
.Lnext_prime:
    inc %l2
    ba .Louter_loop
    nop

.Lcount_init:
    mov 0, %l0
    mov 2, %l2
.Lcount_loop:
    ldub [%i0 + %l2], %l4
    add %l0, %l4, %l0
    inc %l2
    cmp %l2, %i1
    bleu %xcc, .Lcount_loop
    nop

.Ldone:
    ret
    restore %l0, %g0, %o0
.size prime_sieve, .-prime_sieve
