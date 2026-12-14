.section .bss
sieve_flags:
    .skip 201

.section .text
.globl _start
.type _start, @function
_start:
    clr r1
    ldi r16, 0xFF
    out 0x3D, r16
    ldi r16, 0x08
    out 0x3E, r16

    ldi r24, lo8(sieve_flags)
    ldi r25, hi8(sieve_flags)
    ldi r22, 200
    rcall prime_sieve

    cpi r24, 46
    brne .Lfail
    cpi r25, 0
    brne .Lfail

    ldi r24, 0
    break
.Lhalt:
    rjmp .Lhalt

.Lfail:
    ldi r24, 1
    break
    rjmp .Lhalt
.size _start, .-_start
