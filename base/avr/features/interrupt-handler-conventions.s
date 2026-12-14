; Timer ISR preserving SREG and working registers, returning via reti
.equ SREG, 0x3F
.bss
tickCount:
    .space 1

.text
.global __vector_11
__vector_11:
    push r0
    in   r0, SREG
    push r0
    push r16
    lds  r16, tickCount
    inc  r16
    sts  tickCount, r16
    pop  r16
    pop  r0
    out  SREG, r0
    pop  r0
    reti
