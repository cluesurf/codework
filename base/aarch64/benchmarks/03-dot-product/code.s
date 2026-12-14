.section .text
.globl dot_product
.type dot_product, %function
dot_product:
    mov x3, #0
    cbz x2, .Ldone

.Ldot_loop:
    ldr x4, [x0], #8
    ldr x5, [x1], #8
    madd x3, x4, x5, x3
    subs x2, x2, #1
    b.ne .Ldot_loop

.Ldone:
    mov x0, x3
    ret
.size dot_product, .-dot_product
