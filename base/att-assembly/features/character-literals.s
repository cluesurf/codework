.section .rodata
omega_codepoint:
    .long 0x03A9                # Unicode scalar value for 'Ω'

.section .text
.globl read_char_codes
read_char_codes:
    movl $'A', %eax             # ASCII character literal 'A' (65)
    movl omega_codepoint(%rip), %edx
    movl %eax, (%rdi)
    movl %edx, 4(%rdi)
    ret
