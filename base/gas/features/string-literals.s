.section .rodata
greeting:
    .asciz "Hello, \"world\"\n"
    greeting_len = . - greeting - 1

.text
.globl ends_with_newline
ends_with_newline:
    lea greeting(%rip), %rax
    movzbl greeting_len - 1(%rax), %ecx
    cmp $0x0A, %ecx
    sete %al
    movzbl %al, %eax
    ret
