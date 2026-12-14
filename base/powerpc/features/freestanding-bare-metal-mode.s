# Bare-metal object with zero OS, libc, or allocator dependencies
.section .text
.globl add_mmio
.type add_mmio, @function
add_mmio:
    add 3, 3, 4
    blr
