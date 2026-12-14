.section .bss
output_buffer:
    .skip 16

.section .text
.globl _start
.type _start, @function
_start:
    clr r1
    ldi r16, 0xFF
    out 0x3D, r16
    ldi r16, 0x08
    out 0x3E, r16

    ldi r24, lo8(output_buffer)
    ldi r25, hi8(output_buffer)
    rcall hello_message

    cpi r24, 14
    brne .Lfail
    lds r18, output_buffer
    cpi r18, 'H'
    brne .Lfail
    lds r18, output_buffer + 13
    cpi r18, 10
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
