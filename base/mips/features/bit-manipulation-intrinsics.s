.set noreorder
.section .text
.globl inspect_bits
inspect_bits:
    clz $v1, $a0           # leadingZeros(0x000000F5) -> 24
    rotr $a1, $a0, 28      # rotateLeft(0xF5, 4) == rotr 28 -> 0x00000F50
    move $t0, $a0
    li $v0, 0              # popcount accumulator
pop_loop:
    beq $t0, $zero, pop_done
    nop
    addiu $t1, $t0, -1
    and $t0, $t0, $t1
    j pop_loop
    addiu $v0, $v0, 1      # popcount -> 6
pop_done:
    jr $ra
    nop
