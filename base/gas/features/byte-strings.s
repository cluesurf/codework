.section .rodata
magic:
    .ascii "PNG"
    .byte 0x0A
    magic_len = . - magic

.text
.globl read_magic
read_magic:
    mov $magic_len, %rax
    lea magic(%rip), %rcx
    movzbl 3(%rcx), %edx
    ret
