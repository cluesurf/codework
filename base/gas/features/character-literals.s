.section .rodata
letter:
    .long 'A
omega:
    .long 0x03A9

.text
.globl read_codepoints
read_codepoints:
    movl letter(%rip), %eax
    movl omega(%rip), %edx
    ret
