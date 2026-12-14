.section .rodata
magic:
    .byte 'P', 'N', 'G', 0x0A
    .equ magic_len, . - magic

.section .text
.globl inspect_magic
inspect_magic:
    movq $magic_len, %rax       # length = 4 raw octets
    movzbl magic(%rip), %ecx    # 'P' (0x50)
    movzbl magic+3(%rip), %edx  # 0x0A
    ret
