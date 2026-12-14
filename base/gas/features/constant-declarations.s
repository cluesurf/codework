.equ MAX_RETRIES, 3

.text
.globl total_attempts
total_attempts:
    lea MAX_RETRIES(%rdi), %rax
    ret
