; Bare-metal object with zero OS or libc linkage: nasm -f elf64 mmio.asm
bits 64
section .text
global add_mmio
add_mmio:
    lea eax, [rdi + rsi]
    ret
