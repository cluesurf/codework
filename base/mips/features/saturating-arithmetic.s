.set noreorder
.section .text
.globl saturating_u8
saturating_u8:
    li $t0, 250
    addiu $v0, $t0, 20     # 270
    sltiu $t1, $v0, 256
    li $t2, 255
    movz $v0, $t2, $t1     # clamp overflow -> 255
    li $t0, 5
    li $t3, 12
    subu $v1, $t0, $t3
    sltu $t1, $t0, $t3
    jr $ra
    movn $v1, $zero, $t1   # clamp underflow -> 0
