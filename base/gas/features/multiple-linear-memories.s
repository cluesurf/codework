.section .code_data, "aw", @progbits
code_data:
    .zero 64

.section .scratch_data, "aw", @progbits
scratch_data:
    .zero 64

.text
.globl isolate_memories
isolate_memories:
    lea code_data(%rip), %rdi
    lea scratch_data(%rip), %rsi
    movb $0x11, 0(%rdi)
    movb $0x22, 0(%rsi)
    movzbl 0(%rdi), %eax
    movzbl 0(%rsi), %edx
    ret
