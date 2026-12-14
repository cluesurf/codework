; Bare-metal object with zero OS, libc, or heap runtime:
;   nasm -f elf64 add_mmio.s -o add_mmio.o
bits 64
default rel

section .text
    global add_mmio

add_mmio:
    lea eax, [rdi + rsi]
    ret
