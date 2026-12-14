.include "code.s"

.section "socket","ax",@progbits
.globl test_hello_world
.type test_hello_world, @function
test_hello_world:
    r1 = r10
    r1 += -16
    call hello_message
    if r0 != 14 goto .Lfail

    r2 = *(u8 *)(r10 - 16)
    if r2 != 0x48 goto .Lfail
    r2 = *(u8 *)(r10 - 3)
    if r2 != 0x0a goto .Lfail

    r0 = 0
    exit

.Lfail:
    r0 = 1
    exit
.size test_hello_world, .-test_hello_world

.section "license","a",@progbits
.asciz "GPL"
