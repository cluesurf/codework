@ Assemble bare-metal with zero OS or libc: arm-none-eabi-as mmio.s -o mmio.o
.syntax unified
.arch armv7-a
.text
.global add_mmio
.type add_mmio, %function
add_mmio:
    add r0, r0, r1
    bx lr
