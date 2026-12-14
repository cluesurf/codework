.section .data
values:
    .word 10, 20, 30, 40

.section .text
.globl inspect_pointer_offsets
inspect_pointer_offsets:
    la t0, values         # ptr = &values[0]
    addi t1, t0, 8        # ptr + 2 elements (2 * 4 bytes)
    lw a0, 0(t1)          # *(ptr + 2) == 30
    addi t2, t0, 12       # ptr + 3 elements
    sub a1, t2, t0
    srli a1, a1, 2        # (ptr + 3) - ptr == 3 elements
    ret
