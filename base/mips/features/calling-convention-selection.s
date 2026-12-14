.set noreorder
.section .text
.globl add_integers
.type add_integers, @function
add_integers:
    jr $ra
    addu $v0, $a0, $a1     # MIPS O32 C ABI: $a0, $a1 -> $v0

.globl invoke_c_abi
invoke_c_abi:
    la $t9, add_integers   # O32 PIC indirect call register $t9
    li $a0, 19
    jr $t9
    li $a1, 23             # returns 42
