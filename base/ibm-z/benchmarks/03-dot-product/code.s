.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    lghi %r0, 0
    ltgr %r4, %r4
    jz .Ldone

.Ldot_loop:
    lg %r1, 0(%r2)
    msg %r1, 0(%r3)
    agr %r0, %r1
    aghi %r2, 8
    aghi %r3, 8
    brctg %r4, .Ldot_loop

.Ldone:
    lgr %r2, %r0
    br %r14
.size dot_product, .-dot_product
