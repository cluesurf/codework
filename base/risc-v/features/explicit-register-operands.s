.section .text
.globl add_registers
add_registers:
    add a0, a0, a1        # a0 = a0 + a1 using explicit hardware registers
    ret
