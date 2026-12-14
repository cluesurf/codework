.equ MAX_RETRIES, 3

.section .text
.globl total_attempts
total_attempts:
    addi a0, a0, MAX_RETRIES
    ret
