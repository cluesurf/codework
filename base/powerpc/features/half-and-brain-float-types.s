# PowerPC VSX binary16 (2-byte IEEE half-float) load, add, and store
.section .data
half_a: .short 0x3E00
half_b: .short 0x4080
half_c: .short 0x63D1
.equ HALF_BYTES, 2

.section .text
.globl add_float16
add_float16:
    lis 3, half_a@ha; lhz 4, half_a@l(3)
    lis 3, half_b@ha; lhz 5, half_b@l(3)
    mtvsrd 1, 4; xscvhpdp 1, 1
    mtvsrd 2, 5; xscvhpdp 2, 2
    xsadddp 1, 1, 2
    xscvdphp 1, 1
    mfvsrd 3, 1
    blr
