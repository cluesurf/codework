.section .progmem.data,"a",@progbits
flash_vector_a:
    .byte 1, 2, 3, 4, 5, 6, 7, 8
flash_vector_b:
    .byte 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
vector_a:
    .skip 8
vector_b:
    .skip 8

.section .text
.globl _start
.type _start, @function
_start:
    clr r1
    ldi r16, 0xFF
    out 0x3D, r16
    ldi r16, 0x08
    out 0x3E, r16

    ldi r30, lo8(flash_vector_a)
    ldi r31, hi8(flash_vector_a)
    ldi r26, lo8(vector_a)
    ldi r27, hi8(vector_a)
    ldi r18, 8
.Lcopy_a:
    lpm r19, Z+
    st X+, r19
    dec r18
    brne .Lcopy_a

    ldi r30, lo8(flash_vector_b)
    ldi r31, hi8(flash_vector_b)
    ldi r26, lo8(vector_b)
    ldi r27, hi8(vector_b)
    ldi r18, 8
.Lcopy_b:
    lpm r19, Z+
    st X+, r19
    dec r18
    brne .Lcopy_b

    ldi r24, lo8(vector_a)
    ldi r25, hi8(vector_a)
    ldi r22, lo8(vector_b)
    ldi r23, hi8(vector_b)
    ldi r20, 8
    rcall dot_product

    cpi r24, 0xF8
    brne .Lfail
    cpi r25, 0x07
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
