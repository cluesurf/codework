BITS 64
; Assemble with: yasm -f elf64 freestanding.asm (zero libc or OS runtime)
section .text
global add_mmio
add_mmio:
    lea eax, [edi + esi]
    ret
