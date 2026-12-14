# Assemble freestanding object with zero libc: as add_mmio.s -o add_mmio.o
.text
.globl add_mmio
.type add_mmio, @function
add_mmio:
    lea (%edi,%esi,1), %eax
    ret
.size add_mmio, . - add_mmio
