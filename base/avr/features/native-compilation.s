; Assemble directly to native ATmega328P machine code:
; avr-gcc -mmcu=atmega328p -nostdlib hello.s -o hello.elf
.equ UCSR0A, 0x00C0
.equ UDR0,   0x00C6
.global _start
_start:
    ldi r30, lo8(msg)
    ldi r31, hi8(msg)
.Lprint:
    lpm r16, Z+
    tst r16
    breq .Lhalt
.Lwait:
    lds r17, UCSR0A
    sbrs r17, 5
    rjmp .Lwait
    sts UDR0, r16
    rjmp .Lprint
.Lhalt: rjmp .Lhalt
.section .rodata
msg:
    .asciz "Hello, Ada!\n"
