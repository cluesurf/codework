.include "code.s"

.section "socket","ax",@progbits
.globl test_dot_product
.type test_dot_product, @function
test_dot_product:
    r4 = 1
    *(u64 *)(r10 - 64) = r4
    r4 = 2
    *(u64 *)(r10 - 56) = r4
    r4 = 3
    *(u64 *)(r10 - 48) = r4
    r4 = 4
    *(u64 *)(r10 - 40) = r4
    r4 = 5
    *(u64 *)(r10 - 32) = r4
    r4 = 6
    *(u64 *)(r10 - 24) = r4
    r4 = 7
    *(u64 *)(r10 - 16) = r4
    r4 = 8
    *(u64 *)(r10 - 8) = r4

    r4 = 10
    *(u64 *)(r10 - 128) = r4
    r4 = 20
    *(u64 *)(r10 - 120) = r4
    r4 = 30
    *(u64 *)(r10 - 112) = r4
    r4 = 40
    *(u64 *)(r10 - 104) = r4
    r4 = 50
    *(u64 *)(r10 - 96) = r4
    r4 = 60
    *(u64 *)(r10 - 88) = r4
    r4 = 70
    *(u64 *)(r10 - 80) = r4
    r4 = 80
    *(u64 *)(r10 - 72) = r4

    r1 = r10
    r1 += -64
    r2 = r10
    r2 += -128
    r3 = 8
    call dot_product
    if r0 != 2040 goto .Lfail

    r0 = 0
    exit

.Lfail:
    r0 = 1
    exit
.size test_dot_product, .-test_dot_product

.section "license","a",@progbits
.asciz "GPL"
