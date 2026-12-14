.syntax unified
.arm

.section .text
.globl dot_product
.type dot_product, %function
dot_product:
    push {r4, r5}
    mov r3, #0
    cmp r2, #0
    beq .Ldone

.Ldot_loop:
    ldr r4, [r0], #4
    ldr r5, [r1], #4
    mla r3, r4, r5, r3
    subs r2, r2, #1
    bne .Ldot_loop

.Ldone:
    mov r0, r3
    pop {r4, r5}
    bx lr
.size dot_product, .-dot_product
