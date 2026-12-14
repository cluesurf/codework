.section .bss
.balign 8
sieve_flags:
    .skip 1001
.balign 2
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    aghi %r15, -160
    larl %r2, sieve_flags
    lghi %r3, 1000
    brasl %r14, prime_sieve
    lgr %r6, %r2
    lgr %r1, %r2

    larl %r4, output_buffer
    aghi %r4, 31
    mvi 0(%r4), 10
    lghi %r5, 1
    lghi %r3, 10
.Lformat_loop:
    dsgr %r0, %r3
    aghi %r0, 48
    aghi %r4, -1
    stc %r0, 0(%r4)
    aghi %r5, 1
    ltgr %r1, %r1
    jnz .Lformat_loop

    lghi %r2, 1
    lgr %r3, %r4
    lgr %r4, %r5
    lghi %r1, 4
    svc 0

    cghi %r6, 168
    je .Lpass
    lghi %r2, 1
    j .Lexit
.Lpass:
    lghi %r2, 0
.Lexit:
    lghi %r1, 1
    svc 0
.size _start, .-_start
