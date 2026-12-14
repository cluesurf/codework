.section .data
code_data:
    .space 64

.section .scratch_mem,"aw",@progbits
scratch_data:
    .space 64

.section .text
.globl isolated_memories
isolated_memories:
    leaq code_data(%rip), %rdi      # memory 0 base
    leaq scratch_data(%rip), %rsi   # memory 1 base
    movb $0x11, (%rdi)              # memory 0[0] = 0x11
    movb $0x22, (%rsi)              # memory 1[0] = 0x22
    movzbl (%rdi), %eax             # 0x11
    movzbl (%rsi), %edx             # 0x22
    ret
