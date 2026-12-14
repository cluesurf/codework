.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    ldi r18, 0
    ldi r19, 0
    tst r20
    breq .Ldone

    movw r26, r24
    movw r30, r22
.Ldot_loop:
    ld r21, X+
    ld r23, Z+
    mul r21, r23
    add r18, r0
    adc r19, r1
    dec r20
    brne .Ldot_loop
    clr r1

.Ldone:
    movw r24, r18
    ret
.size dot_product, .-dot_product
