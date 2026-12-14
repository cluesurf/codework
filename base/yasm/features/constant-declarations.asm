BITS 64
MAX_RETRIES equ 3

section .text
global total_attempts
total_attempts:
    lea rax, [rdi + MAX_RETRIES]
    ret
