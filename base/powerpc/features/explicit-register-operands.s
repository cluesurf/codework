# Add argument registers r3 and r4 directly into return register r3
.globl add_registers
add_registers:
    add 3, 3, 4
    blr
