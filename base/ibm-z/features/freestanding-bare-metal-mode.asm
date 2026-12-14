# Assemble freestanding with no libc: s390x-linux-gnu-gcc -ffreestanding -nostdlib -c
.section .text
.globl add_mmio
add_mmio:
    alr %r2, %r3
    llgfr %r2, %r2
    br %r14
