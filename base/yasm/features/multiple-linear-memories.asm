BITS 64
section .code_data align=16
mem0_base: db 0x11, 0, 0, 0

section .scratch_data align=16
mem1_base: db 0x22, 0, 0, 0

section .text
global read_isolated_memories
read_isolated_memories:
    movzx eax, byte [rel mem0_base]
    movzx edx, byte [rel mem1_base]
    ret
