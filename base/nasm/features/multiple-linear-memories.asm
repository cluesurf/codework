section .data
code_data:    times 16 db 0

section .scratch alloc noexec write align=16
scratch_data: times 16 db 0

section .text
global isolated_memories
isolated_memories:
    lea r8, [rel code_data]
    lea r9, [rel scratch_data]
    mov byte [r8], 0x11
    mov byte [r9], 0x22
    movzx eax, byte [r8]
    movzx edx, byte [r9]
    ret
