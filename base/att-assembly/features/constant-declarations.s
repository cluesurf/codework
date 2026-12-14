.equ MAX_RETRIES, 3

.section .text
.globl total_attempts
total_attempts:
    movq %rdi, %rax
    addq $MAX_RETRIES, %rax     # MAX_RETRIES + extra (returns 5 for 2)
    ret
