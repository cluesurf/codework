.section .text
.globl check_radix_42
check_radix_42:
    movl $0b101010, %eax        # binary 42
    movl $052, %ecx             # octal 42
    movl $0x2A, %edx            # hexadecimal 42
    cmpl %ecx, %eax
    sete %r8b
    cmpl %edx, %eax
    sete %r9b
    andb %r9b, %r8b
    movzbl %r8b, %eax
    ret
