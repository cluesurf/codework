.section "socket","ax",@progbits
.globl dot_product
.type dot_product, @function
dot_product:
    r0 = 0
    if r3 == 0 goto .Ldone
    if r3 <= 8 goto .Ldot_loop
    r3 = 8

.Ldot_loop:
    r4 = *(u64 *)(r1 + 0)
    r5 = *(u64 *)(r2 + 0)
    r4 *= r5
    r0 += r4
    r1 += 8
    r2 += 8
    r3 -= 1
    if r3 != 0 goto .Ldot_loop

.Ldone:
    exit
.size dot_product, .-dot_product
