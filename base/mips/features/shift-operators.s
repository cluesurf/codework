.set noreorder
.section .text
.globl shift_ops
shift_ops:
    li $t0, 3
    sll $v0, $t0, 2        # 3 << 2 == 12
    li $t1, -16
    sra $v1, $t1, 2        # arithmetic right shift -> -4
    jr $ra
    srl $a0, $t1, 2        # logical unsigned right shift -> 1073741820
