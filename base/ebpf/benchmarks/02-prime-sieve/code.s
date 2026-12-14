.section "socket","ax",@progbits
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    if r2 < 2 goto .Lreturn_zero
    if r2 <= 100 goto .Lbounds_ok
    r2 = 100
.Lbounds_ok:

    r3 = 0
    *(u8 *)(r1 + 0) = r3
    *(u8 *)(r1 + 1) = r3
    r3 = 1
    r4 = 2
.Lfill_loop:
    r5 = r1
    r5 += r4
    *(u8 *)(r5 + 0) = r3
    r4 += 1
    if r4 <= r2 goto .Lfill_loop

    r4 = 2
.Louter_loop:
    r5 = r4
    r5 *= r4
    if r5 > r2 goto .Lcount_init
    r3 = r1
    r3 += r4
    r0 = *(u8 *)(r3 + 0)
    if r0 == 0 goto .Lnext_prime
    r0 = 0
.Lmark_loop:
    r3 = r1
    r3 += r5
    *(u8 *)(r3 + 0) = r0
    r5 += r4
    if r5 <= r2 goto .Lmark_loop
.Lnext_prime:
    r4 += 1
    goto .Louter_loop

.Lcount_init:
    r0 = 0
    r4 = 2
.Lcount_loop:
    r3 = r1
    r3 += r4
    r5 = *(u8 *)(r3 + 0)
    r0 += r5
    r4 += 1
    if r4 <= r2 goto .Lcount_loop
    exit

.Lreturn_zero:
    r0 = 0
    exit
.size prime_sieve, .-prime_sieve
