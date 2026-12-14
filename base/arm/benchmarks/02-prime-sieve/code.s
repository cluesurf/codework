.syntax unified
.arm

.section .text
.globl prime_sieve
.type prime_sieve, %function
prime_sieve:
    cmp r1, #2
    movlo r0, #0
    bxlo lr

    push {r4, r5, r6, lr}

    mov r2, #0
    strb r2, [r0, #0]
    strb r2, [r0, #1]
    mov r2, #1
    mov r3, #2
.Lfill_loop:
    strb r2, [r0, r3]
    add r3, r3, #1
    cmp r3, r1
    bls .Lfill_loop

    mov r2, #2
.Louter_loop:
    mul r3, r2, r2
    cmp r3, r1
    bhi .Lcount_init
    ldrb r4, [r0, r2]
    cmp r4, #0
    beq .Lnext_prime
    mov r4, r3
    mov r5, #0
.Lmark_loop:
    strb r5, [r0, r4]
    add r4, r4, r2
    cmp r4, r1
    bls .Lmark_loop
.Lnext_prime:
    add r2, r2, #1
    b .Louter_loop

.Lcount_init:
    mov r6, #0
    mov r2, #2
.Lcount_loop:
    ldrb r4, [r0, r2]
    add r6, r6, r4
    add r2, r2, #1
    cmp r2, r1
    bls .Lcount_loop

    mov r0, r6
    pop {r4, r5, r6, pc}
.size prime_sieve, .-prime_sieve
