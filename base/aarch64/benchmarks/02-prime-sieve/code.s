.section .text
.globl prime_sieve
.type prime_sieve, %function
prime_sieve:
    cmp x1, #2
    b.lo .Lreturn_zero

    strb wzr, [x0, #0]
    strb wzr, [x0, #1]
    mov w2, #1
    mov x3, #2
.Lfill_loop:
    strb w2, [x0, x3]
    add x3, x3, #1
    cmp x3, x1
    b.ls .Lfill_loop

    mov x2, #2
.Louter_loop:
    mul x3, x2, x2
    cmp x3, x1
    b.hi .Lcount_init
    ldrb w4, [x0, x2]
    cbz w4, .Lnext_prime
    mov x4, x3
.Lmark_loop:
    strb wzr, [x0, x4]
    add x4, x4, x2
    cmp x4, x1
    b.ls .Lmark_loop
.Lnext_prime:
    add x2, x2, #1
    b .Louter_loop

.Lcount_init:
    mov x5, #0
    mov x2, #2
.Lcount_loop:
    ldrb w4, [x0, x2]
    add x5, x5, x4
    add x2, x2, #1
    cmp x2, x1
    b.ls .Lcount_loop

    mov x0, x5
    ret

.Lreturn_zero:
    mov x0, #0
    ret
.size prime_sieve, .-prime_sieve
