.option norelax
.section .text
.globl add_mmio
.type add_mmio, @function
add_mmio:
    addw a0, a0, a1       # OS-free bare-metal routine, zero libc linkage
    ret
.size add_mmio, .-add_mmio
