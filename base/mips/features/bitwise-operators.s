.set noreorder
.section .text
.globl bitwise_ops
bitwise_ops:
    li $t0, 0b1100         # maskA = 12
    li $t1, 0b1010         # maskB = 10
    and $v0, $t0, $t1      # 0b1000 (8)
    or $v1, $t0, $t1       # 0b1110 (14)
    xor $a0, $t0, $t1      # 0b0110 (6)
    jr $ra
    xori $a1, $t0, 0b1111  # 4-bit masked NOT -> 0b0011 (3)
