.section .text
.globl add_mmio
# Bare-metal routine with zero libc or OS runtime linkage
add_mmio:
    movl %edi, %eax
    addl %esi, %eax
    ret
