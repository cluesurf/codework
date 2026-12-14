.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    li t0, 2
    bltu a1, t0, .Lreturn_zero

    sb zero, 0(a0)
    sb zero, 1(a0)
    li t1, 1
    mv t2, t0
.Lfill_loop:
    add t3, a0, t2
    sb t1, 0(t3)
    addi t2, t2, 1
    bleu t2, a1, .Lfill_loop

    li t2, 2
.Louter_loop:
    mul t3, t2, t2
    bgtu t3, a1, .Lcount_init
    add t4, a0, t2
    lbu t5, 0(t4)
    beqz t5, .Lnext_prime
    mv t4, t3
.Lmark_loop:
    add t5, a0, t4
    sb zero, 0(t5)
    add t4, t4, t2
    bleu t4, a1, .Lmark_loop
.Lnext_prime:
    addi t2, t2, 1
    j .Louter_loop

.Lcount_init:
    li t0, 0
    li t2, 2
.Lcount_loop:
    add t3, a0, t2
    lbu t4, 0(t3)
    add t0, t0, t4
    addi t2, t2, 1
    bleu t2, a1, .Lcount_loop

    mv a0, t0
    ret

.Lreturn_zero:
    li a0, 0
    ret
.size prime_sieve, .-prime_sieve
