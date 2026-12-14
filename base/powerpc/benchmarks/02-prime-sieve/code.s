.abiversion 2

.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    cmpldi 4, 2
    blt .Lreturn_zero

    li 5, 0
    stb 5, 0(3)
    stb 5, 1(3)
    li 5, 1
    li 6, 2
.Lfill_loop:
    stbx 5, 3, 6
    addi 6, 6, 1
    cmpld 6, 4
    ble .Lfill_loop

    li 6, 2
.Louter_loop:
    mulld 7, 6, 6
    cmpld 7, 4
    bgt .Lcount_init
    lbzx 8, 3, 6
    cmpldi 8, 0
    beq .Lnext_prime
    mr 8, 7
    li 9, 0
.Lmark_loop:
    stbx 9, 3, 8
    add 8, 8, 6
    cmpld 8, 4
    ble .Lmark_loop
.Lnext_prime:
    addi 6, 6, 1
    b .Louter_loop

.Lcount_init:
    li 5, 0
    li 6, 2
.Lcount_loop:
    lbzx 8, 3, 6
    add 5, 5, 8
    addi 6, 6, 1
    cmpld 6, 4
    ble .Lcount_loop

    mr 3, 5
    blr

.Lreturn_zero:
    li 3, 0
    blr
.size prime_sieve, .-prime_sieve
