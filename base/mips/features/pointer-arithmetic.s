.set noreorder
.section .data
values:
    .word 10, 20, 30, 40

.section .text
.globl inspect_pointer_offsets
inspect_pointer_offsets:
    la $t0, values         # ptr = &values[0]
    addiu $t1, $t0, 8      # ptr + 2 elements (2 * 4 bytes)
    lw $v0, 0($t1)         # *(ptr + 2) == 30
    addiu $t2, $t0, 12     # ptr + 3 elements
    subu $v1, $t2, $t0
    jr $ra
    srl $v1, $v1, 2        # (ptr + 3) - ptr == 3 elements
