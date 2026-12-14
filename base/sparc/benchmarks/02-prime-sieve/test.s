.section .bss
.align 8
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, #function
_start:
    save %sp, -176, %sp
    set sieve_flags, %o0
    mov 1000, %o1
    call prime_sieve
    nop
    mov %o0, %l7
    mov %o0, %l0

    set output_buffer, %l5
    add %l5, 31, %l5
    mov 10, %l1
    stb %l1, [%l5]
    mov 1, %l6
.Lformat_loop:
    udivx %l0, %l1, %l2
    mulx %l2, %l1, %l3
    sub %l0, %l3, %l4
    add %l4, 48, %l4
    dec %l5
    stb %l4, [%l5]
    inc %l6
    mov %l2, %l0
    brnz %l0, .Lformat_loop
    nop

    mov 1, %o0
    mov %l5, %o1
    mov %l6, %o2
    mov 4, %g1
    t 0x6d

    cmp %l7, 168
    be %xcc, .Lexit
    mov 0, %o0
    mov 1, %o0
.Lexit:
    mov 1, %g1
    t 0x6d
.size _start, .-_start
