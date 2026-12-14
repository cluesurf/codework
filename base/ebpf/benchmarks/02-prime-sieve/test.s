.include "code.s"

.section "socket","ax",@progbits
.globl test_prime_sieve
.type test_prime_sieve, @function
test_prime_sieve:
    r1 = r10
    r1 += -128
    r2 = 100
    call prime_sieve
    if r0 != 25 goto .Lfail

    r0 = 0
    exit

.Lfail:
    r0 = 1
    exit
.size test_prime_sieve, .-test_prime_sieve

.section "license","a",@progbits
.asciz "GPL"
