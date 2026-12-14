.section .bss
sieve_flags:
    .skip 201

.section .text
.globl main
.type main, @function
main:
    mov.w #sieve_flags, r12
    mov.w #200, r13
    call #prime_sieve

    cmp.w #46, r12
    jne .Lfail
    clr.w r12
    ret

.Lfail:
    mov.w #1, r12
    ret
.size main, .-main
