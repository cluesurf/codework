.section .rodata
values:
    .long 10, 20, 30, 40

.section .text
.globl pointer_offset_and_diff
pointer_offset_and_diff:
    lis 5, values@ha
    addi 5, 5, values@l
    addi 6, 5, 8
    lwz 3, 0(6)
    addi 7, 5, 12
    subf 4, 5, 7
    srwi 4, 4, 2
    blr
