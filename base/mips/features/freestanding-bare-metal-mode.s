.set noreorder
.section .text
.globl add_mmio
.type add_mmio, @function
add_mmio:
    jr $ra
    addu $v0, $a0, $a1     # bare-metal routine, zero OS or libc linkage
.size add_mmio, .-add_mmio
