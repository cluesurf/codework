.set noreorder

.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    sltiu $t0, $a1, 2
    bnez $t0, .Lreturn_zero
    nop

    sb $zero, 0($a0)
    sb $zero, 1($a0)
    li $t0, 1
    li $t1, 2
.Lfill_loop:
    addu $t2, $a0, $t1
    sb $t0, 0($t2)
    addiu $t1, $t1, 1
    sltu $t3, $a1, $t1
    beqz $t3, .Lfill_loop
    nop

    li $t1, 2
.Louter_loop:
    mul $t2, $t1, $t1
    sltu $t3, $a1, $t2
    bnez $t3, .Lcount_init
    nop
    addu $t4, $a0, $t1
    lbu $t5, 0($t4)
    beqz $t5, .Lnext_prime
    nop
    move $t4, $t2
.Lmark_loop:
    addu $t5, $a0, $t4
    sb $zero, 0($t5)
    addu $t4, $t4, $t1
    sltu $t3, $a1, $t4
    beqz $t3, .Lmark_loop
    nop
.Lnext_prime:
    addiu $t1, $t1, 1
    b .Louter_loop
    nop

.Lcount_init:
    li $v0, 0
    li $t1, 2
.Lcount_loop:
    addu $t2, $a0, $t1
    lbu $t3, 0($t2)
    addu $v0, $v0, $t3
    addiu $t1, $t1, 1
    sltu $t4, $a1, $t1
    beqz $t4, .Lcount_loop
    nop
    jr $ra
    nop

.Lreturn_zero:
    li $v0, 0
    jr $ra
    nop
.size prime_sieve, .-prime_sieve
